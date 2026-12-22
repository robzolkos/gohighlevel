# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/emails-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Emails
        ScheduleCampaignRssConfigPublicV2Dto = Data.define(:name, :rss_feed_url, :repeat_after, :repeat_after_time, :rss_feed_limit, :start_at_day, :start_at_month_day, :first_execution_date)
      end
    end
  end
end
