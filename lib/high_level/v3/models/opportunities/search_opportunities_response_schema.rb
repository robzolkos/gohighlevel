# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/opportunities-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Opportunities
        SearchOpportunitiesResponseSchema = Data.define(:id, :name, :monetary_value, :pipeline_id, :pipeline_stage_id, :assigned_to, :status, :source, :last_status_change_at, :last_stage_change_at, :last_action_date, :index_version, :created_at, :updated_at, :forecast_expected_close_date, :forecast_original_close_date, :forecast_slippage_count, :forecast_days_slipped, :forecast_last_slipped_at, :forecast_probability, :effective_probability, :contact_id, :location_id, :contact, :notes, :tasks, :calendar_events, :lost_reason_id, :custom_fields, :followers, :external_object_id)
      end
    end
  end
end
