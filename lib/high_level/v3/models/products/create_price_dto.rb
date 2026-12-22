# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/products-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Products
        CreatePriceDto = Data.define(:name, :type, :currency, :amount, :recurring, :description, :membership_offers, :trial_period, :total_cycles, :setup_fee, :variant_option_ids, :compare_at_price, :location_id, :user_id, :meta, :track_inventory, :available_quantity, :allow_out_of_stock_purchases, :sku, :shipping_options, :is_digital_product, :digital_delivery)
      end
    end
  end
end
