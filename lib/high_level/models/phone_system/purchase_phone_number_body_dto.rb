# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/phone-system.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module PhoneSystem
      PurchasePhoneNumberBodyDto = Data.define(:phone_number, :country_code, :number_type, :address_sid, :bundle_sid, :locality, :region, :fingerprint_id, :skip_location_kyc)
    end
  end
end
