# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/invoices-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Invoices
        RecordPaymentDto = Data.define(:alt_id, :alt_type, :mode, :card, :cheque, :notes, :amount, :meta, :payment_schedule_ids, :fulfilled_at)
      end
    end
  end
end
