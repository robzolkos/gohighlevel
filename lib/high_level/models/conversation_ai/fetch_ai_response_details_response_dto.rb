# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/conversation-ai.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module ConversationAi
      FetchAiResponseDetailsResponseDto = Data.define(:prompt, :intent, :response_message, :faqs, :website, :agent_id, :input, :action_logs, :history, :mode)
    end
  end
end
