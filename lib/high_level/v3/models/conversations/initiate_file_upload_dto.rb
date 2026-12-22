# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/conversations-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Conversations
        InitiateFileUploadDto = Data.define(:location_id, :conversation_id, :filename, :content_type, :file_size, :channel)
      end
    end
  end
end
