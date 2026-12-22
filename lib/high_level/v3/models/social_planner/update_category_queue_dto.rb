# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/social-planner-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module SocialPlanner
        UpdateCategoryQueueDto = Data.define(:location_id, :skip_legacy_watermark, :status, :skip_date_time, :time_slots, :enable_future_posts, :prioritize_new_content)
      end
    end
  end
end
