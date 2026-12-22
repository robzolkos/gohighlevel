# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/opportunities-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Opportunities
        PipelinesResponseSchema = Data.define(:id, :name, :stages, :show_in_funnel, :show_in_pie_chart, :location_id, :use_opportunity_probability, :color_render_mode)
      end
    end
  end
end
