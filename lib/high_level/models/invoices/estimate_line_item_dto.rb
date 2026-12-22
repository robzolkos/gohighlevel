# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/invoices.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module Invoices
      EstimateLineItemDto = Data.define(:name, :description, :product_id, :price_id, :currency, :amount, :qty, :taxes, :automatic_tax_category_id, :is_setup_fee_item, :type, :tax_inclusive, :attachments)
    end
  end
end
