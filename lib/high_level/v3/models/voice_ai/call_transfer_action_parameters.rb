# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/voice-ai-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module VoiceAi
        CallTransferActionParameters = Data.define(:trigger_prompt, :transfer_to_type, :transfer_to_value, :trigger_message, :hear_whisper_message)
      end
    end
  end
end
