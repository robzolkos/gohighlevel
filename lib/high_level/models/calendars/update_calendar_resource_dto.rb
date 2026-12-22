# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/calendars.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module Calendars
      UpdateCalendarResourceDto = Data.define(:location_id, :name, :description, :quantity, :out_of_service, :capacity, :calendar_ids, :is_active)
    end
  end
end
