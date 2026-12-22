# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/products-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Products
        BulkUpdateDto = Data.define(:alt_id, :alt_type, :type, :product_ids, :filters, :price, :compare_at_price, :availability, :collection_ids, :currency)
      end
    end
  end
end
