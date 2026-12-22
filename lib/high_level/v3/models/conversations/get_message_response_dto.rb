# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/conversations-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Conversations
        GetMessageResponseDto = Data.define(:id, :type, :message_type, :location_id, :contact_id, :conversation_id, :date_added, :body, :direction, :status, :content_type, :attachments, :meta, :source, :user_id, :conversation_provider_id, :chat_widget_id)
      end
    end
  end
end
