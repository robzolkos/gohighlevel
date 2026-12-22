# frozen_string_literal: true

require "test_helper"

module HighLevel
  # Models are skipped by eager_load, so nothing else notices when a
  # generated file defines the wrong constant or fails to evaluate.
  class ModelsAutoloadTest < Minitest::Test
    MODELS_DIR = File.expand_path("../../../lib/high_level/models", __dir__)

    def test_every_generated_model_autoloads
      files = Dir.glob("#{MODELS_DIR}/*/*.rb")
      refute_empty files

      failures = files.filter_map { |file| load_failure(file) }

      assert_empty failures, "#{failures.size} of #{files.size} models failed to load"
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

    def load_failure(file)
      app, model = file.delete_prefix("#{MODELS_DIR}/").delete_suffix(".rb").split("/").map { |part| camelize(part) }
      constant = Models.const_get(app).const_get(model)
      "#{app}::#{model} is not a Data class" unless constant < Data
    rescue NameError, ArgumentError, SyntaxError => e
      "#{app}::#{model}: #{e.message}"
    end

    def camelize(name) = name.split("_").map(&:capitalize).join
  end
end
