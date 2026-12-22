# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/invoices-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Invoices
        UpdateInvoiceDto = Data.define(:alt_id, :alt_type, :name, :title, :currency, :description, :business_details, :invoice_number, :contact_id, :contact_details, :terms_notes, :discount, :invoice_items, :automatic_taxes_enabled, :live_mode, :issue_date, :due_date, :payment_schedule, :tips_configuration, :xero_details, :invoice_number_prefix, :payment_methods, :attachments, :miscellaneous_charges)
      end
    end
  end
end
