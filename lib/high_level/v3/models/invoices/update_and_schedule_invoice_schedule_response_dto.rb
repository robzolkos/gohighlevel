# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/invoices-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Invoices
        UpdateAndScheduleInvoiceScheduleResponseDto = Data.define(:id, :status, :live_mode, :alt_id, :alt_type, :name, :schedule, :invoices, :business_details, :currency, :contact_details, :discount, :items, :total, :title, :terms_notes, :compiled_terms_notes, :created_at, :updated_at)
      end
    end
  end
end
