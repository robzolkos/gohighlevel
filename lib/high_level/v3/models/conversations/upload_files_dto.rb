# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/conversations-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Conversations
        UploadFilesDto = Data.define(:conversation_id, :contact_id, :location_id, :attachment_urls, :chat_service_sid, :is_group_sms)
      end
    end
  end
end
