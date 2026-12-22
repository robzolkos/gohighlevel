# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/ad-publishing-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module AdPublishing
        GoogleAdContentDto = Data.define(:id, :name, :media_type, :headlines, :long_headlines, :descriptions, :final_url, :path1, :path2, :is_deleted, :ad_error, :publishing_status, :ad_id, :ad_campaign_id, :ad_group_id, :google_ad_id, :media, :call_to_action_label, :business_name, :youtube_video_links, :carousel_cards, :placements, :custom_channels)
      end
    end
  end
end
