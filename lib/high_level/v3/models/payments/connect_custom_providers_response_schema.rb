# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/payments-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Payments
        ConnectCustomProvidersResponseSchema = Data.define(:name, :description, :payments_url, :query_url, :image_url, :id, :location_id, :marketplace_app_id, :payment_provider, :deleted, :created_at, :updated_at, :trace_id)
      end
    end
  end
end
