# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/calendars-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Calendars
        CalendarEventDto = Data.define(:id, :address, :title, :calendar_id, :location_id, :contact_id, :group_id, :appointment_status, :assigned_user_id, :users, :notes, :description, :is_recurring, :rrule, :deleted, :start_time, :end_time, :date_added, :date_updated, :assigned_resources, :created_by, :master_event_id)
      end
    end
  end
end
