# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/businesses-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Businesses
        CreateBusinessDto = Data.define(:name, :location_id, :phone, :email, :website, :address, :city, :postal_code, :state, :country, :description)
      end
    end
  end
end
