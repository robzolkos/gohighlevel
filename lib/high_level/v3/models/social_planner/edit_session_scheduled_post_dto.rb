# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/social-planner-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module SocialPlanner
        EditSessionScheduledPostDto = Data.define(:scheduled_date_time, :post, :queue_item_id, :queue_id, :order, :variations, :primary_image, :errors, :category, :current_variation, :timezone, :is_draft, :original_item_id)
      end
    end
  end
end
