# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/products.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module Products
      UpdateInventoryItemDto = Data.define(:price_id, :available_quantity, :allow_out_of_stock_purchases)
    end
  end
end
