# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/social-planner-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module SocialPlanner
        CsvPostSchema = Data.define(:account_ids, :link, :medias, :schedule_date, :summary, :follow_up_comment, :type, :tiktok_post_details, :gmb_post_details, :error_message, :csv_file_type, :media_optimization, :apply_watermark, :status, :updated_at)
      end
    end
  end
end
