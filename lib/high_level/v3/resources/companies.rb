# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/companies-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class Companies < HighLevel::Resources::Base
        # Get Company
        #
        # Get Comapny
        def get_company(company_id:, **_opts)
          request(
            method: :get,
            path: "/companies/#{company_id}",
            security: ["Agency-Access"],
            version: "v3"
          )
        end
      end
    end
  end
end
