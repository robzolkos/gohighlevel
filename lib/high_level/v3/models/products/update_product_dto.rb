# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/products-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Products
        UpdateProductDto = Data.define(:name, :location_id, :description, :product_type, :image, :statement_descriptor, :available_in_store, :medias, :variants, :collection_ids, :is_taxes_enabled, :taxes, :automatic_tax_category_id, :is_label_enabled, :label, :slug, :seo, :tax_inclusive, :prices)
      end
    end
  end
end
