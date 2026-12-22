# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/conversations-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Conversations
        ProcessMessageResponseDto = Data.define(:success, :conversation_id, :message_id, :message, :contact_id, :date_added, :email_message_id)
      end
    end
  end
end
