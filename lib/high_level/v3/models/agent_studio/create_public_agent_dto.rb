# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/agent-studio-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module AgentStudio
        CreatePublicAgentDto = Data.define(:location_id, :name, :description, :agency_id, :author_id, :author_name, :author_email, :status, :version, :nodes, :edges)
      end
    end
  end
end
