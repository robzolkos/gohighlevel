# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/voice-ai-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module VoiceAi
        CallLogDto = Data.define(:id, :contact_id, :agent_id, :is_agent_deleted, :from_number, :created_at, :duration, :trial_call, :executed_call_actions, :summary, :transcript, :translation, :extracted_data, :message_id)
      end
    end
  end
end
