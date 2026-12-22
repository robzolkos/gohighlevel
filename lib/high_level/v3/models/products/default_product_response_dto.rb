# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/products-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Products
        DefaultProductResponseDto = Data.define(:id, :description, :variants, :location_id, :name, :product_type, :available_in_store, :created_at, :updated_at, :statement_descriptor, :image, :collection_ids, :is_taxes_enabled, :taxes, :automatic_tax_category_id, :label, :slug)
      end
    end
  end
end
