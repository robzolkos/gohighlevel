# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/affiliate-manager-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module AffiliateManager
        CommissionListItemResponseDto = Data.define(:id, :product_id, :product_name, :qty, :product_commission, :commission_amount, :amount, :unit_discount, :campaign_name, :commission, :commission_type, :transaction_at, :transaction_id, :affiliate_id, :payout_id, :status, :currency, :is_trial, :customer, :created_at, :event_id, :campaign, :affiliate, :due_at, :live_mode, :tier)
      end
    end
  end
end
