# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/conversation-ai.json @ 192cd68b065a7423c543d82721eb8644cdc883c7
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module ConversationAi
      StopBotDto = Data.define(:stop_bot_detection_type, :stop_bot_trigger_condition, :reactivate_enabled, :sleep_time_unit, :sleep_time, :enabled, :stop_bot_examples, :final_message, :tags)
    end
  end
end
