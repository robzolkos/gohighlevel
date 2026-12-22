# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/agent-studio-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module AgentStudio
        ExecutePublicAgentResponseDto = Data.define(:success, :execution_id, :interaction_id, :response, :type, :next_expected_input, :goal_completion, :execution_status, :flow_switch, :attachments, :generative_outputs)
      end
    end
  end
end
