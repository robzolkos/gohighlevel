# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/proposals-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Proposals
        DocumentDto = Data.define(:location_id, :document_id, :id, :name, :type, :deleted, :is_expired, :document_revision, :fillable_fields, :grand_total, :locale, :status, :payment_status, :recipients, :links, :updated_at, :created_at)
      end
    end
  end
end
