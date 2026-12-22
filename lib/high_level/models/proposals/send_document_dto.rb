# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/proposals.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module Proposals
      SendDocumentDto = Data.define(:location_id, :document_id, :document_name, :medium, :cc_recipients, :notification_settings, :sent_by)
    end
  end
end
