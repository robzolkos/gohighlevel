# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/social-planner-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module SocialPlanner
        PostCreateRequest = Data.define(:account_ids, :summary, :media, :status, :schedule_date, :created_by, :follow_up_comment, :og_tags_details, :type, :post_approval_details, :schedule_time_updated, :tags, :category_id, :tiktok_post_details, :gmb_post_details, :user_id)
      end
    end
  end
end
