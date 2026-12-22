# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/invoices-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Invoices
        ReminderDto = Data.define(:enabled, :email_template, :sms_template, :email_subject, :reminder_id, :reminder_name, :reminder_time, :interval_type, :max_reminders, :reminder_invoice_condition, :reminder_number, :start_time, :end_time, :timezone)
      end
    end
  end
end
