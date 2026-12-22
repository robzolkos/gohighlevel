# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/locations-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Locations
        RecurringTaskUpdateDto = Data.define(:title, :description, :contact_ids, :owners, :rrule_options, :ignore_task_creation)
      end
    end
  end
end
