# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/calendars-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Calendars
        CreateCalendarNotificationDto = Data.define(:receiver_type, :channel, :notification_type, :is_active, :template_id, :body, :subject, :after_time, :before_time, :additional_email_ids, :additional_phone_numbers, :selected_users, :from_address, :from_name, :from_number)
      end
    end
  end
end
