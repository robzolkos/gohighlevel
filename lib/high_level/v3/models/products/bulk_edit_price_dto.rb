# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/products-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Products
        BulkEditPriceDto = Data.define(:id, :name, :amount, :currency, :compare_at_price, :available_quantity, :track_inventory, :allow_out_of_stock_purchases, :sku, :trial_period, :total_cycles, :setup_fee, :shipping_options, :recurring)
      end
    end
  end
end
