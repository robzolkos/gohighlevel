# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/calendars-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Calendars
        AppointmentCreateSchema = Data.define(:title, :meeting_location_type, :meeting_location_id, :override_location_config, :appointment_status, :assigned_user_id, :description, :address, :ignore_date_range, :to_notify, :ignore_free_slot_validation, :rrule, :calendar_id, :location_id, :contact_id, :start_time, :end_time)
      end
    end
  end
end
