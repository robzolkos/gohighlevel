# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/opportunities-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Opportunities
        CreateDtoV3 = Data.define(:pipeline_id, :location_id, :name, :pipeline_stage_id, :status, :contact_id, :monetary_value, :forecast_expected_close_date, :forecast_probability, :assigned_to, :custom_fields)
      end
    end
  end
end
