# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/social-planner-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module SocialPlanner
        CategoryQueueWithCategoryDto = Data.define(:id, :location_id, :category_id, :time_slots, :enable_future_posts, :prioritize_new_content, :current_order, :status, :start_date, :skip_date_time, :current_post_id, :total_posts, :last_scheduled_time, :created_by, :created_at, :updated_at, :category)
      end
    end
  end
end
