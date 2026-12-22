# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/store-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Store
        ShippingRateSchema = Data.define(:alt_id, :alt_type, :name, :description, :currency, :amount, :condition_type, :min_condition, :max_condition, :is_carrier_rate, :shipping_carrier_id, :percentage_of_rate_fee, :shipping_carrier_services, :id, :shipping_zone_id, :created_at, :updated_at)
      end
    end
  end
end
