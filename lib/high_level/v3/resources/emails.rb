# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/emails-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class Emails < HighLevel::Resources::Base
        # List templates
        #
        # Get list of templates by location
        def list_email_templates(location_id:, limit: nil, offset: nil, search: nil, sort_by: nil, sort_order: nil, archived: nil, folder_id: nil, include: nil, **_opts)
          request(
            method: :get,
            path: "/emails/locations/#{location_id}/templates",
            security: ["Location-Access"],
            params: { "limit" => limit, "offset" => offset, "search" => search, "sortBy" => sort_by, "sortOrder" => sort_order, "archived" => archived, "folderId" => folder_id, "include" => include }.compact,
            version: "v3"
          )
        end

        # Create an email template
        #
        # Create a new email template
        def create_email_template(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/emails/locations/#{location_id}/templates",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # Import an email template
        #
        # Import a template from a provider URL
        def import_email_template(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/emails/locations/#{location_id}/templates/import",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # Create a template folder
        #
        # Create a new template folder
        def create_template_folder(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/emails/locations/#{location_id}/templates/folders",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # Get Email Template by ID
        #
        # Get a single email template by its ID
        def get_email_template(location_id:, template_id:, **_opts)
          request(
            method: :get,
            path: "/emails/locations/#{location_id}/templates/#{template_id}",
            security: ["Location-Access"],
            version: "v3"
          )
        end

        # Update an email template
        #
        # Update email template
        def update_email_template(location_id:, template_id:, body:, **_opts)
          request(
            method: :patch,
            path: "/emails/locations/#{location_id}/templates/#{template_id}",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # Delete a template
        def delete_email_template(location_id:, template_id:, **_opts)
          request(
            method: :delete,
            path: "/emails/locations/#{location_id}/templates/#{template_id}",
            security: ["Location-Access"],
            version: "v3"
          )
        end

        # Get Campaign Statistics
        #
        # Get statistics for email campaigns, workflows, or bulk actions
        def get_campaign_stats(location_id:, source:, source_id:, sub_source_id: nil, **_opts)
          request(
            method: :get,
            path: "/emails/locations/#{location_id}/campaigns/stats/#{source}/#{source_id}",
            security: ["Location-Access"],
            params: { "subSourceId" => sub_source_id }.compact,
            version: "v3"
          )
        end

        # List Email Campaigns
        #
        # Get list of email campaigns for a location
        def list_email_campaigns(location_id:, limit: nil, offset: nil, search: nil, status: nil, **_opts)
          request(
            method: :get,
            path: "/emails/locations/#{location_id}/campaigns/emails",
            security: ["Location-Access"],
            params: { "limit" => limit, "offset" => offset, "search" => search, "status" => status }.compact,
            version: "v3"
          )
        end

        # Create Email Campaign
        #
        # Create a new email campaign
        def create_email_campaign(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/emails/locations/#{location_id}/campaigns/emails",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # Get Email Campaign by ID
        #
        # Get a single email campaign by its ID
        def get_email_campaign(location_id:, campaign_id:, **_opts)
          request(
            method: :get,
            path: "/emails/locations/#{location_id}/campaigns/emails/#{campaign_id}",
            security: ["Location-Access"],
            version: "v3"
          )
        end

        # Update Email Campaign
        #
        # Update an email campaign draft
        def update_email_campaign(location_id:, campaign_id:, body:, **_opts)
          request(
            method: :patch,
            path: "/emails/locations/#{location_id}/campaigns/emails/#{campaign_id}",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # Delete Campaign
        #
        # Delete a campaign
        def delete_campaign(location_id:, campaign_id:, **_opts)
          request(
            method: :delete,
            path: "/emails/locations/#{location_id}/campaigns/emails/#{campaign_id}",
            security: ["Location-Access"],
            version: "v3"
          )
        end

        # List Workflow Campaigns
        #
        # Get list of workflow campaigns for a location
        def list_workflow_campaigns(location_id:, limit: nil, offset: nil, search: nil, status: nil, **_opts)
          request(
            method: :get,
            path: "/emails/locations/#{location_id}/campaigns/workflows",
            security: ["Location-Access"],
            params: { "limit" => limit, "offset" => offset, "search" => search, "status" => status }.compact,
            version: "v3"
          )
        end

        # Get Workflow Campaign by ID
        #
        # Get a single workflow campaign by its ID
        def get_workflow_campaign(location_id:, campaign_id:, **_opts)
          request(
            method: :get,
            path: "/emails/locations/#{location_id}/campaigns/workflows/#{campaign_id}",
            security: ["Location-Access"],
            version: "v3"
          )
        end

        # List Bulk Action Campaigns
        #
        # Get list of bulk action campaigns for a location
        def list_bulk_action_campaigns(location_id:, limit: nil, offset: nil, search: nil, date_from: nil, date_to: nil, status: nil, **_opts)
          request(
            method: :get,
            path: "/emails/locations/#{location_id}/campaigns/bulk-actions",
            security: ["Location-Access"],
            params: { "limit" => limit, "offset" => offset, "search" => search, "dateFrom" => date_from, "dateTo" => date_to, "status" => status }.compact,
            version: "v3"
          )
        end

        # Get Bulk Action Campaign by ID
        #
        # Get a single bulk action campaign by its ID
        def get_bulk_action_campaign(location_id:, campaign_id:, **_opts)
          request(
            method: :get,
            path: "/emails/locations/#{location_id}/campaigns/bulk-actions/#{campaign_id}",
            security: ["Location-Access"],
            version: "v3"
          )
        end

        # Schedule Campaign
        #
        # Schedule or start an email campaign. The campaign must be in draft, cancelled, or paused status.
        def schedule_campaign(location_id:, campaign_id:, body:, **_opts)
          request(
            method: :post,
            path: "/emails/locations/#{location_id}/campaigns/emails/#{campaign_id}/schedule",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end
      end
    end
  end
end
