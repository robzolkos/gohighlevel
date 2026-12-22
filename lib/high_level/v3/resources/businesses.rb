# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/businesses-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class Businesses < HighLevel::Resources::Base
        # Get Business
        def get_business(business_id:, **_opts)
          request(
            method: :get,
            path: "/businesses/#{business_id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Update Business
        def update_business(business_id:, body:, **_opts)
          request(
            method: :put,
            path: "/businesses/#{business_id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete Business
        def delete_business(business_id:, **_opts)
          request(
            method: :delete,
            path: "/businesses/#{business_id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Get Businesses by Location
        def get_businesses_by_location(location_id: nil, limit: nil, skip: nil, **_opts)
          request(
            method: :get,
            path: "/businesses/",
            security: ["bearer"],
            params: { "locationId" => location_id, "limit" => limit, "skip" => skip }.compact,
            version: "v3"
          )
        end

        # Create Business
        def create_business(body:, **_opts)
          request(
            method: :post,
            path: "/businesses/",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end
      end
    end
  end
end
