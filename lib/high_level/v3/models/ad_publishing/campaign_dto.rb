# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/ad-publishing-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module AdPublishing
        CampaignDto = Data.define(:id, :name, :location_id, :advertising_channel_type, :advertising_channel_sub_type, :goal_type, :budget, :audience, :network_settings, :bidding_strategy, :assets, :is_eu_political_ads, :ad_groups, :campaign_goal, :ad_schedule, :publishing_status, :google_ad_account_id, :unpublished_changes, :maximum_cpc, :google_campaign_id, :source, :advanced_options)
      end
    end
  end
end
