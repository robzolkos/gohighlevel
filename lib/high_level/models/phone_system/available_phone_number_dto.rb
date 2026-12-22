# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/phone-system.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module PhoneSystem
      AvailablePhoneNumberDto = Data.define(:phone_number, :friendly_name, :iso_country, :lata, :locality, :rate_center, :latitude, :longitude, :region, :postal_code, :address_requirements, :beta, :capabilities, :price)
    end
  end
end
