# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/store-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Store
        GetAvailableShippingRates = Data.define(:alt_id, :alt_type, :country, :address, :amount_available, :total_order_amount, :weight_available, :total_order_weight, :source, :products, :coupon_code)
      end
    end
  end
end
