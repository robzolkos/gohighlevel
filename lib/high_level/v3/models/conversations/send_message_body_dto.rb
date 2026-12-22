# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/conversations-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Conversations
        SendMessageBodyDto = Data.define(:type, :sub_type, :contact_id, :appointment_id, :attachments, :email_from, :email_cc, :email_bcc, :html, :message, :subject, :reply_message_id, :template_id, :thread_id, :scheduled_timestamp, :conversation_provider_id, :email_to, :custom_subtype_id, :email_reply_mode, :from_number, :to_number, :forward, :status, :uses_native_scheduling_ai, :optimization_period)
      end
    end
  end
end
