# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/opportunities-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Opportunities
        UpsertOpportunityDto = Data.define(:id, :pipeline_id, :location_id, :followers, :is_remove_all_followers, :followers_action_type, :name, :status, :pipeline_stage_id, :monetary_value, :forecast_expected_close_date, :forecast_probability, :assigned_to, :lost_reason_id)
      end
    end
  end
end
