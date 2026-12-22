# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/social-planner-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module SocialPlanner
        CreatedQueueItemWithVariationsDto = Data.define(:id, :order, :variations, :primary_image, :last_scheduled_time, :queue_id, :post_id, :modified_post_payload, :parent_post_id, :errors, :current_variation, :created_at, :updated_at, :deleted, :location_id)
      end
    end
  end
end
