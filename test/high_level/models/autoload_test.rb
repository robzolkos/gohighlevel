# frozen_string_literal: true

require "test_helper"

module HighLevel
  # Models are skipped by eager_load, so nothing else notices when a
  # generated file defines the wrong constant or fails to evaluate.
  class ModelsAutoloadTest < Minitest::Test
    LIB_DIR = File.expand_path("../../../lib/high_level", __dir__)

    def test_every_generated_model_autoloads
      assert_models_autoload Models, "#{LIB_DIR}/models"
    end

    def test_every_generated_v3_model_autoloads
      assert_models_autoload V3::Models, "#{LIB_DIR}/v3/models"
    end

    def test_lowercase_schema_names_become_constants
      assert_equal %i[id name status location_id], Models::Campaigns::CampaignsSchema.members
    end

    def test_acronym_schema_names_follow_the_file_name
      assert_operator Models::AdManager::AdCampaignDto, :<, Data
    end

    def test_colliding_field_names_are_emitted_once
      assert_equal 1, Models::Emails::ScheduleDto.members.count(:id)
    end

    private

    def assert_models_autoload(namespace, dir)
      files = Dir.glob("#{dir}/*/*.rb")
      refute_empty files

      failures = files.filter_map { |file| load_failure(namespace, file.delete_prefix("#{dir}/")) }

      assert_empty failures, "#{failures.size} of #{files.size} models failed to load"
    end

    def load_failure(namespace, file)
      app, model = file.delete_suffix(".rb").split("/").map { |part| camelize(part) }
      constant = namespace.const_get(app).const_get(model)
      "#{app}::#{model} is not a Data class" unless constant < Data
    rescue NameError, ArgumentError, SyntaxError => e
      "#{app}::#{model}: #{e.message}"
    end

    def camelize(name) = name.split("_").map(&:capitalize).join
  end
end
