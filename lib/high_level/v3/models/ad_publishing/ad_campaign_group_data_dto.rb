# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/ad-publishing-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module AdPublishing
        AdCampaignGroupDataDto = Data.define(:id, :location_id, :budget, :ad_campaigns, :ad_budget_optimization, :objective_type, :name, :ad_campaign_group_id, :publishing_status, :linked_in_ad_account_id, :unpublished_changes, :meta, :linked_in_error)
      end
    end
  end
end
