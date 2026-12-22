# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/payments-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Payments
        UpdateCouponParams = Data.define(:alt_id, :alt_type, :name, :code, :discount_type, :discount_value, :start_date, :end_date, :usage_limit, :product_ids, :price_ids, :variant_ids, :apply_to_future_payments, :apply_to_future_payments_config, :limit_per_customer, :id)
      end
    end
  end
end
