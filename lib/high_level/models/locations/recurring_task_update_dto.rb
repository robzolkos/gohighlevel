# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/locations.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module Locations
      RecurringTaskUpdateDto = Data.define(:title, :description, :contact_ids, :owners, :rrule_options, :ignore_task_creation)
    end
  end
end
