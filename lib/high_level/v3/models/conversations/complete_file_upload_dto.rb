# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/conversations-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Conversations
        CompleteFileUploadDto = Data.define(:upload_id, :file_path, :location_id, :conversation_id, :filename)
      end
    end
  end
end
