# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/saas-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Saas
        AgencyPlanResponseDto = Data.define(:plan_id, :title, :description, :saas_products, :add_ons, :plan_level, :trial_period, :user_limit, :contact_limit, :prices, :category_id, :snapshot_id, :product_id, :is_saa_sv2, :provider_location_id, :created_at, :updated_at)
      end
    end
  end
end
