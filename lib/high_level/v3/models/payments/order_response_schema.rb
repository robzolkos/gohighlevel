# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/payments-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Payments
        OrderResponseSchema = Data.define(:id, :alt_id, :alt_type, :contact_id, :contact_name, :contact_email, :currency, :amount, :subtotal, :discount, :status, :live_mode, :total_products, :source_type, :source_name, :source_id, :source_meta, :coupon_code, :created_at, :updated_at, :source_sub_type, :fulfillment_status, :onetime_products, :recurring_products, :created_by)
      end
    end
  end
end
