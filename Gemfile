# frozen_string_literal: true

source "https://rubygems.org"

gemspec

group :development, :test do
  gem "minitest", "~> 6.0"
  gem "rake", "~> 13.0"
  gem "rubocop", "~> 1.89"
  gem "simplecov", "~> 1.1", require: false
  gem "webmock", "~> 3.26"
  gem "yard", "~> 0.9"

  # Storage backends — runtime-optional for users; required here so the
  # backend contract tests exercise each one.
  gem "activerecord", "~> 8.1"
  gem "redis", "~> 6.0"
  gem "sqlite3", "~> 2.10"
end
