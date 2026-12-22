# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/marketplace-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Marketplace
        RaiseChargeBodyDto = Data.define(:app_id, :meter_id, :event_id, :user_id, :location_id, :company_id, :description, :price, :units, :event_time)
      end
    end
  end
end
