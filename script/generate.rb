#!/usr/bin/env ruby
# frozen_string_literal: true

# Emits Ruby resource + model code from a vendored OpenAPI app spec.
#
# Usage:
#   script/generate.rb                # all apps
#   script/generate.rb contacts       # one app
#   script/generate.rb contacts opportunities
#
# Output lands under lib/high_level/resources/<app>.rb and
# lib/high_level/models/<app>/*.rb, or the same paths under
# lib/high_level/v3/ for the specs in apps/v3/. Re-running with the same spec SHA is
# byte-identical (idempotent); script/drift_check.rb relies on that.

require "json"
require "fileutils"
require "open3"

ROOT = File.expand_path("..", __dir__)

# One generation of the HighLevel API: where its specs live, where the
# generated code goes, and the modules it is nested in.
Api = Struct.new(:specs, :spec_suffix, :lib, :namespace, :base_class, :pins_version, keyword_init: true) do
  def apps = Dir.glob(spec_path("*"), base: ROOT).map { |path| File.basename(path, "#{spec_suffix}.json") }
  def spec_path(app) = File.join(specs, "#{app}#{spec_suffix}.json")
  def spec?(app) = File.exist?(File.join(ROOT, spec_path(app)))
  def registry_path = File.join(lib, "resource_registry.rb")
end

APIS = [
  Api.new(specs: "vendor/openapi/apps", spec_suffix: "", lib: "lib/high_level",
          namespace: %w[HighLevel], base_class: "Base", pins_version: false),
  # v3 mixes endpoints that expect `Version: v3` with ones that still
  # expect a dated version, so each method sends the one its spec names.
  Api.new(specs: "vendor/openapi/apps/v3", spec_suffix: "-v3", lib: "lib/high_level/v3",
          namespace: %w[HighLevel V3], base_class: "HighLevel::Resources::Base", pins_version: true)
].freeze

VERSION_FILE = File.join(ROOT, "vendor/openapi/VERSION")

class Generator
  HTTP_METHODS = %w[get post put patch delete].freeze
  SKIP_HEADER_PARAMS = %w[Version version].freeze

  # Apps shipped as hand-written code rather than generated. The OAuth
  # spec is covered by HighLevel::Oauth, which owns the flows plus the
  # form-encoded transport — the generic generator would emit a
  # JSON-encoded resource that's wire-incompatible.
  SKIP_APPS = %w[oauth].freeze

  RUBY_KEYWORDS = %w[
    BEGIN END alias and begin break case class def defined do else elsif end
    ensure false for if in module next nil not or redo rescue retry return
    self super then true undef unless until when while yield
  ].freeze

  def initialize(app_name, sha:, api:)
    @api = api
    @app_slug = app_name              # source-of-truth name (e.g. "voice-ai") — for the header comment
    @app_snake = snake_case(app_name) # filesystem-friendly (e.g. "voice_ai")
    @sha = sha
    @spec = JSON.parse(File.read(File.join(ROOT, api.spec_path(app_name))))
  end

  def generate
    emit_resource
    emit_models
  end

  private

  def emit_resource
    operations = collect_operations
    path = File.join(ROOT, @api.lib, "resources", "#{@app_snake}.rb")
    FileUtils.mkdir_p(File.dirname(path))
    File.write(path, render_resource(operations))
  end

  def emit_models
    schemas = @spec.dig("components", "schemas") || {}
    dir = File.join(ROOT, @api.lib, "models", @app_snake)
    FileUtils.mkdir_p(dir)
    schemas.each do |name, schema|
      next unless object_schema?(schema)

      File.write(File.join(dir, "#{snake_case(name)}.rb"), render_model(name, schema))
    end
  end

  def collect_operations
    @spec.fetch("paths").flat_map do |path, methods|
      HTTP_METHODS.filter_map do |verb|
        op = methods[verb]
        next unless op

        build_operation(verb, path, op)
      end
    end
  end

  def build_operation(verb, path, op)
    params = op["parameters"] || []
    # Some specs leave path parameters undeclared, so the path template has
    # the final say on which ones a method needs.
    declared = params.select { |p| p["in"] == "path" }.map { |p| p["name"] }
    path_names = declared | path.scan(/\{(\w+)\}/).flatten
    query_params = params.select { |p| p["in"] == "query" && !path_names.include?(p["name"]) }
    header_params = params.select do |p|
      p["in"] == "header" && !SKIP_HEADER_PARAMS.include?(p["name"]) && !path_names.include?(p["name"])
    end

    {
      method_name: snake_case(op.fetch("operationId")),
      summary: op["summary"],
      description: op["description"],
      verb: verb.to_sym,
      path: path,
      path_params: path_names.map { |name| { "name" => name } },
      query_params: query_params,
      header_params: header_params,
      body_required: !op["requestBody"].nil?,
      multipart: multipart?(op),
      version: (declared_version(params) if @api.pins_version),
      security: (op["security"] || []).flat_map(&:keys).uniq
    }
  end

  def multipart?(op)
    op.dig("requestBody", "content")&.keys == ["multipart/form-data"]
  end

  def declared_version(params)
    params.find { |p| SKIP_HEADER_PARAMS.include?(p["name"]) }&.dig("schema", "enum")&.first
  end

  # Wraps code in the API's module nesting; rubocop fixes the indentation.
  def nest(*modules, code)
    [*modules.map { |name| "module #{name}" }, code, *modules.map { "end" }].join("\n")
  end

  def render_resource(operations)
    class_name = pascal_case(@app_slug)
    methods = operations.map { |op| render_method(op) }.join("\n\n")

    render_file(<<~RUBY, "Resources")
      class #{class_name} < #{@api.base_class}
      #{methods}
      end
    RUBY
  end

  def render_method(op)
    kwargs = method_kwargs(op)
    body_lines = method_body(op)
    yard = render_yard(op)

    [
      yard,
      "def #{op[:method_name]}(#{kwargs})",
      *body_lines.map { |l| "  #{l}" },
      "end"
    ].reject(&:empty?).join("\n")
  end

  def method_kwargs(op)
    parts = op[:path_params].map { |p| "#{safe_param_name(p["name"])}:" } +
            op[:query_params].map { |p| "#{safe_param_name(p["name"])}: nil" } +
            op[:header_params].map { |p| "#{safe_param_name(p["name"])}: nil" }
    parts << "body:" if op[:body_required]
    parts << "**_opts"
    parts.join(", ")
  end

  def method_body(op)
    lines = []
    lines << "request("
    lines << "  method: :#{op[:verb]},"
    lines << "  path: #{render_path(op)},"
    lines << "  security: #{op[:security].inspect},"
    if op[:query_params].any?
      query_pairs = op[:query_params].map { |p| "#{p["name"].inspect} => #{safe_param_name(p["name"])}" }
      lines << "  params: { #{query_pairs.join(", ")} }.compact,"
    end
    if op[:header_params].any?
      header_pairs = op[:header_params].map { |p| "#{p["name"].inspect} => #{safe_param_name(p["name"])}" }
      lines << "  headers: { #{header_pairs.join(", ")} }.compact,"
    end
    lines << "  body: body," if op[:body_required]
    lines << "  multipart: true," if op[:multipart]
    lines << "  version: #{op[:version].inspect}," if op[:version]
    lines << ")"
    lines
  end

  def render_path(op)
    interpolated = op[:path].gsub(/\{(\w+)\}/) do
      "\#{#{safe_param_name(Regexp.last_match(1))}}"
    end
    %("#{interpolated}")
  end

  def render_yard(op)
    lines = []
    if op[:summary] && !op[:summary].empty?
      summary_first, *rest = op[:summary].split("\n")
      lines << "# #{summary_first}"
      rest.each { |line| lines << "# #{line}" }
    end
    if op[:description] && !op[:description].empty? && op[:description] != op[:summary]
      lines << "#" unless lines.empty?
      op[:description].split("\n").each { |line| lines << "# #{line}".rstrip }
    end
    lines.join("\n")
  end

  def render_model(name, schema)
    # Specs can carry both `id` and `_id`, which snake-case to one member;
    # Data.define raises on duplicates.
    fields = (schema["properties"] || {}).keys.map { |k| ":#{snake_case(k)}" }.uniq
    body = fields.any? ? "Data.define(#{fields.join(", ")})" : "Data.define"

    render_file("#{model_constant(name)} = #{body}", "Models", pascal_case(@app_slug))
  end

  def render_file(code, *modules)
    <<~RUBY
      # frozen_string_literal: true

      # GENERATED FROM #{@api.spec_path(@app_slug)} @ #{@sha}
      # DO NOT EDIT — regenerate via bin/generate.

      #{nest(*@api.namespace, *modules, code)}
    RUBY
  end

  # Zeitwerk derives the constant from the file name, so derive it the same
  # way: `AdCampaignDTO` lives in ad_campaign_dto.rb and must be
  # `AdCampaignDto`. This also upcases schemas like `campaignsSchema`, which
  # would otherwise be emitted as a local variable.
  def model_constant(name)
    snake_case(name).split("_").map(&:capitalize).join
  end

  def object_schema?(schema)
    schema.is_a?(Hash) && (schema["type"] == "object" || schema["properties"].is_a?(Hash))
  end

  def snake_case(str)
    str.to_s
       .gsub(/[\s-]+/, "_")
       .gsub(/([A-Z]+)([A-Z][a-z])/, '\1_\2')
       .gsub(/([a-z\d])([A-Z])/, '\1_\2')
       .gsub(/_+/, "_")
       .gsub(/^_|_$/, "")
       .downcase
  end

  # Snake-case a parameter name and suffix with underscore if the result
  # is a Ruby keyword (e.g. `end` → `end_`).
  def safe_param_name(name)
    snake = snake_case(name)
    RUBY_KEYWORDS.include?(snake) ? "#{snake}_" : snake
  end

  def pascal_case(str)
    str.to_s.split(/[-_]/).map(&:capitalize).join
  end
end

def read_pinned_sha
  return "unknown" unless File.exist?(VERSION_FILE)

  File.read(VERSION_FILE).lines.first&.strip || "unknown"
end

def rubocop_autocorrect!(files)
  return if files.empty?

  cmd = ["bundle", "exec", "rubocop", "-A", "--fail-level", "error", *files]
  out, status = Open3.capture2e(*cmd, chdir: ROOT)
  return if status.success?

  warn out
  abort "rubocop autocorrect failed — generated files are unformatted (is `bundle install` up to date?)"
end

def emit_resource_registry(app_names, sha, api)
  namespace = api.namespace.join("::")
  entries = app_names.sort.map do |app|
    "#{app.tr("-", "_")}: #{namespace}::Resources::#{app.split(/[-_]/).map(&:capitalize).join}"
  end

  File.write(File.join(ROOT, api.registry_path), <<~RUBY)
    # frozen_string_literal: true

    # GENERATED FROM #{api.specs}/*.json @ #{sha}
    # DO NOT EDIT — regenerate via bin/generate.

    #{api.namespace.map { |name| "module #{name}" }.join("\n")}
    RESOURCE_REGISTRY = {
    #{entries.join(",\n")}
    }.freeze
    #{api.namespace.map { "end" }.join("\n")}
  RUBY
end

def generate_apps(api, app_names, sha)
  app_names.flat_map do |app|
    Generator.new(app, sha: sha, api: api).generate
    puts "generated #{api.spec_path(app)}"
    snake = app.tr("-", "_")
    ["#{api.lib}/resources/#{snake}.rb", "#{api.lib}/models/#{snake}/"]
  end
end

def main
  filter = ARGV.dup
  sha = read_pinned_sha

  unknown = filter.reject { |app| APIS.any? { |api| api.spec?(app) } }
  abort "no spec for: #{unknown.join(", ")}" if unknown.any?

  changed = APIS.flat_map do |api|
    apps = filter.empty? ? api.apps : filter.select { |app| api.spec?(app) }
    apps -= Generator::SKIP_APPS
    files = generate_apps(api, apps, sha)
    # Only regenerate the registry when running over the full set; partial
    # runs would otherwise drop registry entries for apps we didn't touch.
    next files unless filter.empty?

    emit_resource_registry(apps, sha, api)
    files << api.registry_path
  end

  rubocop_autocorrect!(changed)
end

main if __FILE__ == $PROGRAM_NAME
