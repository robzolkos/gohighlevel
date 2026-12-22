# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/calendars-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Calendars
        AppointmentSchemaResponse = Data.define(:calendar_id, :location_id, :contact_id, :start_time, :end_time, :title, :meeting_location_type, :appointment_status, :assigned_user_id, :address, :is_recurring, :rrule, :date_added, :date_updated, :id)
      end
    end
  end
end
