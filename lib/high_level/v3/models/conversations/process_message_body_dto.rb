# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/conversations-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Conversations
        ProcessMessageBodyDto = Data.define(:type, :attachments, :message, :conversation_id, :contact_id, :conversation_provider_id, :html, :subject, :email_from, :email_to, :email_cc, :email_bcc, :email_message_id, :alt_id, :direction, :date, :call)
      end
    end
  end
end
