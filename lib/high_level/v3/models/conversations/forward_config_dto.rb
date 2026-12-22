# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/conversations-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Conversations
        ForwardConfigDto = Data.define(:is_forwarded, :forward_whole_thread, :message_id, :email_message_id, :source_contact_id, :source_conversation_id, :to_email, :recipient_contact_id, :recipient_conversation_id)
      end
    end
  end
end
