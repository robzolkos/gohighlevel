# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/phone-system-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module PhoneSystem
        PurchasePhoneNumberBodyDto = Data.define(:phone_number, :address_sid, :bundle_sid, :country_code, :number_type, :payment_intent_id, :stripe_account_id, :payment_method_id, :locality, :region, :fingerprint_id, :skip_location_kyc)
      end
    end
  end
end
