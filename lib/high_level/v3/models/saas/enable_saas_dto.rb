# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/saas-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Saas
        EnableSaasDto = Data.define(:stripe_account_id, :name, :email, :stripe_customer_id, :company_id, :is_saa_sv2, :contact_id, :provider_location_id, :description, :saas_plan_id, :price_id)
      end
    end
  end
end
