# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/products-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Products
        DefaultPriceResponseDto = Data.define(:id, :membership_offers, :variant_option_ids, :location_id, :product, :user_id, :name, :type, :currency, :amount, :recurring, :created_at, :updated_at, :compare_at_price, :track_inventory, :available_quantity, :allow_out_of_stock_purchases)
      end
    end
  end
end
