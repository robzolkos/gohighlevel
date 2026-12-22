# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/conversation-ai.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module ConversationAi
      HumanHandOverDto = Data.define(:enabled, :trigger_condition, :examples, :assign_to_user_id, :skip_assign_to_user, :create_task, :reactivate_enabled, :sleep_time_unit, :sleep_time, :final_message, :tags, :handover_type)
    end
  end
end
