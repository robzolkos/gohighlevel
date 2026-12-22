# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/payments-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Payments
        PostRecordOrderPaymentBody = Data.define(:alt_id, :alt_type, :mode, :card, :cheque, :notes, :amount, :meta, :is_partial_payment)
      end
    end
  end
end
