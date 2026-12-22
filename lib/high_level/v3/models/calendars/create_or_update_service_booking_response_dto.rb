# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/calendars-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Calendars
        CreateOrUpdateServiceBookingResponseDto = Data.define(:booking_id, :location_id, :contact_id, :service_location_id, :title, :start_time, :end_time, :services, :timezone, :status, :deleted, :date_added, :date_updated, :created_by, :meeting_location, :messages)
      end
    end
  end
end
