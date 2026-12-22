# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/campaigns-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class Campaigns < HighLevel::Resources::Base
        # Get Campaigns
        def get_campaigns(location_id: nil, status: nil, **_opts)
          request(
            method: :get,
            path: "/campaigns/",
            security: ["bearer"],
            params: { "locationId" => location_id, "status" => status }.compact,
            version: "v3"
          )
        end
      end
    end
  end
end
