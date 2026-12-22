# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/locations-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Locations
        CreateLocationDto = Data.define(:name, :phone, :company_id, :address, :city, :state, :country, :postal_code, :website, :timezone, :prospect_info, :settings, :social, :twilio, :mailgun, :snapshot_id)
      end
    end
  end
end
