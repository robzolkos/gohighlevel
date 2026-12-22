# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/calendars-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Calendars
        ScheduleObjectResponseDto = Data.define(:id, :name, :location_id, :rules, :timezone, :date_added, :date_updated, :user_id, :calendar_ids, :deleted)
      end
    end
  end
end
