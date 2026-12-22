# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/saas-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Saas
        SaasLocationDto = Data.define(:location_id, :company_id, :saas_mode, :subscription_id, :customer_id, :name, :email, :provider_location_id, :is_saa_sv2, :subscription_info)
      end
    end
  end
end
