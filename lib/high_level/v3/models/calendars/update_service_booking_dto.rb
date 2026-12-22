# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/calendars-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Calendars
        UpdateServiceBookingDto = Data.define(:service_location_id, :meeting_location, :title, :status, :start_time, :end_time, :timezone, :services)
      end
    end
  end
end
