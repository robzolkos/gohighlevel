# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/invoices-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Invoices
        EstimateTemplateResponseDto = Data.define(:alt_id, :alt_type, :id, :live_mode, :deleted, :name, :currency, :business_details, :items, :discount, :title, :estimate_number_prefix, :attachments, :updated_by, :total, :created_at, :updated_at, :v, :automatic_taxes_enabled, :terms_notes)
      end
    end
  end
end
