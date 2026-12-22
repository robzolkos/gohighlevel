# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/locations-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Locations
        CreateLocationSuccessfulResponseDto = Data.define(:id, :company_id, :name, :phone, :email, :address, :city, :state, :domain, :country, :postal_code, :website, :timezone, :settings, :social)
      end
    end
  end
end
