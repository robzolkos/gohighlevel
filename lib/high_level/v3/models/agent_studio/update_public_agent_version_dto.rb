# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/agent-studio-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module AgentStudio
        UpdatePublicAgentVersionDto = Data.define(:location_id, :version_name, :description, :nodes, :edges, :global_variables, :input_variables, :runtime_variables, :global_config, :user_id, :user_name)
      end
    end
  end
end
