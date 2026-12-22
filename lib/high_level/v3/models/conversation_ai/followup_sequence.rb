# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/conversation-ai-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module ConversationAi
        FollowupSequence = Data.define(:id, :followup_time_unit, :followup_time, :ai_enabled_message, :trigger_workflow, :custom_message, :workflow_id, :contact_requested)
      end
    end
  end
end
