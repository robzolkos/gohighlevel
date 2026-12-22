# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/conversation-ai-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module ConversationAi
        UpdateEmployeeDto = Data.define(:name, :business_name, :mode, :channels, :is_primary, :wait_time, :wait_time_unit, :sleep_enabled, :sleep_time, :sleep_time_unit, :personality, :goal, :instructions, :auto_pilot_max_messages, :knowledge_base_ids, :respond_to_images, :respond_to_audio, :sleep_on_manual_message, :sleep_on_workflow_message)
      end
    end
  end
end
