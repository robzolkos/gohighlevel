# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/calendars-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Calendars
        CreatePublicServiceBookingDto = Data.define(:location_id, :contact_id, :start_time, :end_time, :timezone, :services, :service_location_id, :meeting_location, :title, :status)
      end
    end
  end
end
