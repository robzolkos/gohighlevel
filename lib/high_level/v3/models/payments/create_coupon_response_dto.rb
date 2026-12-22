# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/payments-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Payments
        CreateCouponResponseDto = Data.define(:id, :usage_count, :limit_per_customer, :alt_id, :alt_type, :name, :code, :discount_type, :discount_value, :status, :start_date, :end_date, :apply_to_future_payments, :apply_to_future_payments_config, :user_id, :created_at, :updated_at, :trace_id)
      end
    end
  end
end
