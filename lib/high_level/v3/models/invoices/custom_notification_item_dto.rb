# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/invoices-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Invoices
        CustomNotificationItemDto = Data.define(:enabled, :email_template, :sms_template, :from_name, :from_email, :email_subject, :default_email_template_id)
      end
    end
  end
end
