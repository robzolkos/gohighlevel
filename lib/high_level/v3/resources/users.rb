# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/users-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class Users < HighLevel::Resources::Base
        # Search Users
        def search_users(company_id: nil, query: nil, skip: nil, limit: nil, location_id: nil, type: nil, role: nil, ids: nil, sort: nil, sort_direction: nil, enabled2way_sync: nil, **_opts)
          request(
            method: :get,
            path: "/users/search",
            security: %w[Agency-Access Location-Access],
            params: { "companyId" => company_id, "query" => query, "skip" => skip, "limit" => limit, "locationId" => location_id, "type" => type, "role" => role, "ids" => ids, "sort" => sort, "sortDirection" => sort_direction, "enabled2waySync" => enabled2way_sync }.compact,
            version: "v3"
          )
        end

        # Filter Users by Email
        #
        # Filter users by company ID, deleted status, and email array
        def filter_users_by_email(body:, **_opts)
          request(
            method: :post,
            path: "/users/search/filter-by-email",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Get User
        def get_user(user_id:, **_opts)
          request(
            method: :get,
            path: "/users/#{user_id}",
            security: %w[Agency-Access Location-Access],
            version: "v3"
          )
        end

        # Update User
        def update_user(user_id:, body:, **_opts)
          request(
            method: :put,
            path: "/users/#{user_id}",
            security: %w[Agency-Access Location-Access],
            body: body,
            version: "v3"
          )
        end

        # Delete User
        def delete_user(user_id:, **_opts)
          request(
            method: :delete,
            path: "/users/#{user_id}",
            security: %w[Agency-Access Location-Access],
            version: "v3"
          )
        end

        # Create User
        def create_user(body:, **_opts)
          request(
            method: :post,
            path: "/users/",
            security: %w[Agency-Access Location-Access],
            body: body,
            version: "v3"
          )
        end
      end
    end
  end
end
