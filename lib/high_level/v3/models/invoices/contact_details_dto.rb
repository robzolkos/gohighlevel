# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/invoices-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Invoices
        ContactDetailsDto = Data.define(:id, :name, :phone_no, :email, :additional_emails, :company_name, :address, :custom_fields)
      end
    end
  end
end
