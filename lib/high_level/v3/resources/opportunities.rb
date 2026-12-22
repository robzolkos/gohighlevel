# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/opportunities-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class Opportunities < HighLevel::Resources::Base
        # Get lost reason
        def get_lost_reason(location_id: nil, name: nil, deleted: nil, query: nil, skip: nil, limit: nil, get_count: nil, **_opts)
          request(
            method: :get,
            path: "/opportunities/lost-reason",
            security: ["bearer"],
            params: { "locationId" => location_id, "name" => name, "deleted" => deleted, "query" => query, "skip" => skip, "limit" => limit, "getCount" => get_count }.compact,
            version: "v3"
          )
        end

        # Search Opportunity
        def search_opportunity(q: nil, status: nil, campaign_id: nil, id: nil, order: nil, end_date: nil, start_after: nil, start_after_id: nil, date: nil, country: nil, page: nil, limit: nil, get_tasks: nil, get_notes: nil, get_calendar_events: nil, location_id: nil, pipeline_id: nil, pipeline_stage_id: nil, contact_id: nil, assigned_to: nil, **_opts)
          request(
            method: :get,
            path: "/opportunities/search",
            security: ["bearer"],
            params: { "q" => q, "status" => status, "campaignId" => campaign_id, "id" => id, "order" => order, "endDate" => end_date, "startAfter" => start_after, "startAfterId" => start_after_id, "date" => date, "country" => country, "page" => page, "limit" => limit, "getTasks" => get_tasks, "getNotes" => get_notes, "getCalendarEvents" => get_calendar_events, "locationId" => location_id, "pipelineId" => pipeline_id, "pipelineStageId" => pipeline_stage_id, "contactId" => contact_id, "assignedTo" => assigned_to }.compact,
            version: "v3"
          )
        end

        # Search Opportunities
        #
        # Search Opportunities based on combinations of advanced filters. Documentation Link - https://doc.clickup.com/8631005/d/h/87cpx-424216/7bf11bc9b94f80f
        def search_opportunities_advanced(body:, **_opts)
          request(
            method: :post,
            path: "/opportunities/search",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get Pipelines
        def get_pipelines(location_id: nil, **_opts)
          request(
            method: :get,
            path: "/opportunities/pipelines",
            security: ["bearer"],
            params: { "locationId" => location_id }.compact,
            version: "v3"
          )
        end

        # Get Opportunity
        def get_opportunity(id:, **_opts)
          request(
            method: :get,
            path: "/opportunities/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Update Opportunity
        def update_opportunity(id:, body:, **_opts)
          request(
            method: :put,
            path: "/opportunities/#{id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete Opportunity
        def delete_opportunity(id:, **_opts)
          request(
            method: :delete,
            path: "/opportunities/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Update Opportunity Status
        def update_opportunity_status(id:, body:, **_opts)
          request(
            method: :put,
            path: "/opportunities/#{id}/status",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Upsert Opportunity
        def upsert_opportunity(body:, **_opts)
          request(
            method: :post,
            path: "/opportunities/upsert",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Add Followers
        def add_followers_opportunity(id:, body:, **_opts)
          request(
            method: :post,
            path: "/opportunities/#{id}/followers",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Remove Followers
        #
        # Allows removal of one or all followers from an opportunity.
        def remove_followers_opportunity(id:, body:, is_remove_all_followers: nil, **_opts)
          request(
            method: :delete,
            path: "/opportunities/#{id}/followers",
            security: ["bearer"],
            params: { "isRemoveAllFollowers" => is_remove_all_followers }.compact,
            body: body,
            version: "v3"
          )
        end

        # Create Opportunity
        def create_opportunity(body:, **_opts)
          request(
            method: :post,
            path: "/opportunities/",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end
      end
    end
  end
end
