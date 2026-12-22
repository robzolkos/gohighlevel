# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/payments.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module Payments
      FulfillmentTracking = Data.define(:tracking_number, :shipping_carrier, :tracking_url)
    end
  end
end
