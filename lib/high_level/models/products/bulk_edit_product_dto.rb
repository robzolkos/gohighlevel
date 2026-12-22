# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/products.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module Products
      BulkEditProductDto = Data.define(:id, :name, :description, :image, :available_in_store, :prices, :collection_ids, :is_label_enabled, :is_taxes_enabled, :seo, :slug, :automatic_tax_category_id, :tax_inclusive, :taxes, :medias, :label)
    end
  end
end
