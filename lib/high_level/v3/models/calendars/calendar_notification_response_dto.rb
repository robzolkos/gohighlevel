# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/calendars-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Calendars
        CalendarNotificationResponseDto = Data.define(:id, :receiver_type, :additional_email_ids, :additional_phone_numbers, :channel, :notification_type, :is_active, :additional_whatsapp_numbers, :template_id, :body, :subject, :after_time, :before_time, :selected_users, :deleted)
      end
    end
  end
end
