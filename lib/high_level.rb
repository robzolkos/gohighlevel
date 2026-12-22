# frozen_string_literal: true

require "faraday"
require "faraday/multipart"
require "zeitwerk"

# Ruby SDK for the HighLevel (GoHighLevel) API. Start with
# {HighLevel::Client}.
module HighLevel
end

loader = Zeitwerk::Loader.new
loader.tag = "gohighlevel"
loader.push_dir("#{__dir__}/high_level", namespace: HighLevel)
# These files define constants that don't match Zeitwerk's
# file-name-to-constant convention (a SCREAMING_CASE constant, multiple
# error classes, a top-level registry hash), so they're loaded eagerly
# rather than autoloaded.
loader.ignore("#{__dir__}/high_level/version.rb")
loader.ignore("#{__dir__}/high_level/errors.rb")
loader.ignore("#{__dir__}/high_level/resource_registry.rb")
loader.ignore("#{__dir__}/high_level/v3/resource_registry.rb")
# Two classes of files stay autoloadable but are skipped when a host app
# (Rails in CI/production) calls `Zeitwerk::Loader.eager_load_all`:
#
# 1. Optional storage backends top-level-require gems that aren't
#    runtime deps (active_record, mongo, redis) — missing gem → LoadError.
# 2. There are a couple of thousand generated models. They're pure
#    Data.define value objects with no side effects, so loading them on
#    demand saves boot time and memory.
loader.do_not_eager_load(
  "#{__dir__}/high_level/storage/active_record.rb",
  "#{__dir__}/high_level/storage/mongo.rb",
  "#{__dir__}/high_level/storage/redis.rb",
  "#{__dir__}/high_level/models",
  "#{__dir__}/high_level/v3/models"
)
loader.setup

require_relative "high_level/version"
require_relative "high_level/errors"
require_relative "high_level/resource_registry"
require_relative "high_level/v3/resource_registry"
