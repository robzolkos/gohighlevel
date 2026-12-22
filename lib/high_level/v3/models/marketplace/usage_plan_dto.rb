# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/marketplace-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Marketplace
        UsagePlanDto = Data.define(:product_type, :product_name, :usage_unit, :meter_id, :meter_name, :fixed_price_per_unit, :price_type, :min_price_per_unit, :max_price_per_unit, :execution_limit_per_cycle)
      end
    end
  end
end
