# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/calendars-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Calendars
        CalendarNotification = Data.define(:type, :should_send_to_contact, :should_send_to_guest, :should_send_to_user, :should_send_to_selected_users, :selected_users)
      end
    end
  end
end
