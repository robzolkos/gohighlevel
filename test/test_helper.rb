# frozen_string_literal: true

require "simplecov"
SimpleCov.start do
  skip "/test/"

  # Generated code is mechanically derived from the OpenAPI spec — it's
  # exercised by the generator's template tests plus the resource
  # smoke/introspection tests, but it shouldn't dilute the coverage
  # number for hand-written code. (Resources::Base is hand-written.)
  skip "/lib/high_level/models/"
  skip "/lib/high_level/resource_registry.rb"
  skip "/lib/high_level/v3/models/"
  skip "/lib/high_level/v3/resources/"
  skip "/lib/high_level/v3/resource_registry.rb"
  skip do |src|
    src.filename.include?("/lib/high_level/resources/") &&
      !src.filename.end_with?("/base.rb")
  end

  minimum_coverage 90
end

$LOAD_PATH.unshift File.expand_path("../lib", __dir__)
require "gohighlevel"

require "minitest/autorun"
require "webmock/minitest"

WebMock.disable_net_connect!(allow_localhost: true)
