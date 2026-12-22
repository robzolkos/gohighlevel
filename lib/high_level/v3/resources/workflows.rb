# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/workflows-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class Workflows < HighLevel::Resources::Base
        # Get Workflow
        def get_workflow(location_id: nil, **_opts)
          request(
            method: :get,
            path: "/workflows/",
            security: ["bearer"],
            params: { "locationId" => location_id }.compact,
            version: "v3"
          )
        end
      end
    end
  end
end
