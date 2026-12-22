# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/agent-studio-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module AgentStudio
        ExecutePublicAgentDto = Data.define(:message, :execution_id, :input_variables, :version_id, :attachments, :location_id, :contact_id)
      end
    end
  end
end
