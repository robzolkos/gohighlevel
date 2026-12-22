# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/ad-manager.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module AdManager
      AdCampaignDto = Data.define(:id, :locale, :name, :publishing_status, :media_type, :audience, :unit_cost, :campaign_type, :ad_campaign_group_id, :ad_campaign_id, :ads, :linked_in_error, :meta)
    end
  end
end
