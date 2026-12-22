# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/invoices-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Invoices
        CreateInvoiceDto = Data.define(:alt_id, :alt_type, :name, :business_details, :currency, :items, :discount, :terms_notes, :title, :contact_details, :invoice_number, :issue_date, :due_date, :sent_to, :live_mode, :automatic_taxes_enabled, :payment_schedule, :late_fees_configuration, :tips_configuration, :invoice_number_prefix, :payment_methods, :attachments, :miscellaneous_charges)
      end
    end
  end
end
