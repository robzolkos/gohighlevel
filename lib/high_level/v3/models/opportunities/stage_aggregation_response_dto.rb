# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/opportunities-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Opportunities
        StageAggregationResponseDto = Data.define(:pipeline_stage_id, :total_count, :total_value, :weighted_value, :open_value, :open_weighted_value, :won_value)
      end
    end
  end
end
