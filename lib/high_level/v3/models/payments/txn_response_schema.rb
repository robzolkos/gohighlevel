# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/payments-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Payments
        TxnResponseSchema = Data.define(:id, :alt_id, :alt_type, :contact_id, :merged_from_contact_id, :contact_name, :contact_email, :currency, :amount, :status, :live_mode, :entity_type, :entity_id, :entity_source_type, :entity_source_sub_type, :entity_source_name, :entity_source_id, :entity_source_meta, :subscription_id, :charge_id, :charge_snapshot, :payment_provider_type, :payment_provider_connected_account, :ip_address, :created_at, :updated_at, :amount_refunded, :payment_method, :fulfilled_at, :created_by)
      end
    end
  end
end
