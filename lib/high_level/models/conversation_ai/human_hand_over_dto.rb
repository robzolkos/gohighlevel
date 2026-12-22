# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/conversation-ai.json @ 192cd68b065a7423c543d82721eb8644cdc883c7
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module ConversationAi
      HumanHandOverDto = Data.define(:enabled, :trigger_condition, :examples, :assign_to_user_id, :skip_assign_to_user, :create_task, :reactivate_enabled, :sleep_time_unit, :sleep_time, :final_message, :tags, :handover_type)
    end
  end
end
