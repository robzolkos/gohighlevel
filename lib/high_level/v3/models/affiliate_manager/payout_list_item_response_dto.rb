# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/affiliate-manager-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module AffiliateManager
        PayoutListItemResponseDto = Data.define(:id, :location_id, :affiliate_id, :campaign_id, :currency, :amount, :status, :payout_month, :due_at, :paid_at, :paid_meta, :paid_method, :alt_id, :deleted, :is_migrated, :created_at, :updated_at, :campaign, :affiliate_name, :affiliate_email, :payout_method, :affiliate)
      end
    end
  end
end
