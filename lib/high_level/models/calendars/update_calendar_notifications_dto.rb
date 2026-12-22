# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/calendars.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module Calendars
      UpdateCalendarNotificationsDto = Data.define(:receiver_type, :additional_email_ids, :additional_phone_numbers, :selected_users, :channel, :notification_type, :is_active, :deleted, :template_id, :body, :subject, :after_time, :before_time, :from_address, :from_number, :from_name)
    end
  end
end
