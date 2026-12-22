# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/invoices-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Invoices
        UpdateEstimateDto = Data.define(:alt_id, :alt_type, :name, :business_details, :currency, :items, :live_mode, :discount, :terms_notes, :title, :contact_details, :estimate_number, :issue_date, :expiry_date, :sent_to, :automatic_taxes_enabled, :meta, :send_estimate_details, :frequency_settings, :estimate_number_prefix, :user_id, :attachments, :auto_invoice, :miscellaneous_charges, :payment_schedule_config, :estimate_status)
      end
    end
  end
end
