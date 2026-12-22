# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/ad-publishing-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module AdPublishing
        GoogleAdGroupDto = Data.define(:id, :ad_group_id, :name, :ad_campaign_id, :ad_content, :keywords, :publishing_status, :ad_group_error, :google_ad_group_id, :custom_channels, :selected_channels, :google_audience_id, :audience)
      end
    end
  end
end
