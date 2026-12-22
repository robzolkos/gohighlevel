# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/conversation-ai.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module ConversationAi
      StopBotDto = Data.define(:stop_bot_detection_type, :stop_bot_trigger_condition, :reactivate_enabled, :sleep_time_unit, :sleep_time, :enabled, :stop_bot_examples, :final_message, :tags)
    end
  end
end
