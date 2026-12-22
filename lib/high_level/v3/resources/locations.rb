# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/locations-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class Locations < HighLevel::Resources::Base
        # Search
        #
        # Search Sub-Account (Formerly Location)
        def search_locations(company_id: nil, skip: nil, limit: nil, order: nil, email: nil, **_opts)
          request(
            method: :get,
            path: "/locations/search",
            security: %w[Agency-Access Location-Access],
            params: { "companyId" => company_id, "skip" => skip, "limit" => limit, "order" => order, "email" => email }.compact,
            version: "v3"
          )
        end

        # Get Sub-Account (Formerly Location)
        #
        # Get details of a Sub-Account (Formerly Location) by passing the sub-account id
        def get_location(location_id:, **_opts)
          request(
            method: :get,
            path: "/locations/#{location_id}",
            security: %w[Location-Access Agency-Access],
            version: "v3"
          )
        end

        # Put Sub-Account (Formerly Location)
        #
        # Update a Sub-Account (Formerly Location) based on the data provided
        def put_location(location_id:, body:, **_opts)
          request(
            method: :put,
            path: "/locations/#{location_id}",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Delete Sub-Account (Formerly Location)
        #
        # Delete a Sub-Account (Formerly Location) from the Agency
        def delete_location(location_id:, delete_twilio_account: nil, **_opts)
          request(
            method: :delete,
            path: "/locations/#{location_id}",
            security: ["Agency-Access"],
            params: { "deleteTwilioAccount" => delete_twilio_account }.compact,
            version: "v3"
          )
        end

        # Get Permissions
        #
        # Get Sub-Account (Formerly Location) permissions
        def get_location_permissions(location_id:, **_opts)
          request(
            method: :get,
            path: "/locations/#{location_id}/permissions",
            security: ["Agency-Access"],
            version: "v3"
          )
        end

        # Update Permissions
        #
        # Update Sub-Account (Formerly Location) permissions
        def update_location_permissions(location_id:, body:, **_opts)
          request(
            method: :put,
            path: "/locations/#{location_id}/permissions",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Get Tags
        #
        # Get Sub-Account (Formerly Location) Tags
        def get_location_tags(location_id:, **_opts)
          request(
            method: :get,
            path: "/locations/#{location_id}/tags",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Create Tag
        #
        # Create tag
        def create_tag(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/locations/#{location_id}/tags",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get tag by id
        def get_tag_by_id(location_id:, tag_id:, **_opts)
          request(
            method: :get,
            path: "/locations/#{location_id}/tags/#{tag_id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Update tag
        def update_tag(location_id:, tag_id:, body:, **_opts)
          request(
            method: :put,
            path: "/locations/#{location_id}/tags/#{tag_id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete tag
        def delete_tag(location_id:, tag_id:, **_opts)
          request(
            method: :delete,
            path: "/locations/#{location_id}/tags/#{tag_id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Task Search Filter
        #
        # Task Search
        def task_search(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/locations/#{location_id}/tasks/search",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get Recurring Task By Id
        def get_recurring_task_by_id(id:, location_id:, **_opts)
          request(
            method: :get,
            path: "/locations/#{location_id}/recurring-tasks/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Update Recurring Task
        def update_recurring_task(id:, location_id:, body:, **_opts)
          request(
            method: :put,
            path: "/locations/#{location_id}/recurring-tasks/#{id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete Recurring Task
        def delete_recurring_task(id:, location_id:, **_opts)
          request(
            method: :delete,
            path: "/locations/#{location_id}/recurring-tasks/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Create Recurring Task
        def create_recurring_task(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/locations/#{location_id}/recurring-tasks",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get Custom Fields
        def get_custom_fields(location_id:, model: nil, **_opts)
          request(
            method: :get,
            path: "/locations/#{location_id}/customFields",
            security: ["bearer"],
            params: { "model" => model }.compact,
            version: "v3"
          )
        end

        # Create Custom Field
        def create_custom_field(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/locations/#{location_id}/customFields",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get Custom Field
        def get_custom_field(location_id:, id:, **_opts)
          request(
            method: :get,
            path: "/locations/#{location_id}/customFields/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Update Custom Field
        def update_custom_field(location_id:, id:, body:, **_opts)
          request(
            method: :put,
            path: "/locations/#{location_id}/customFields/#{id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete Custom Field
        def delete_custom_field(location_id:, id:, **_opts)
          request(
            method: :delete,
            path: "/locations/#{location_id}/customFields/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Uploads File to customFields
        def upload_file_custom_fields(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/locations/#{location_id}/customFields/upload",
            security: ["bearer"],
            body: body,
            multipart: true,
            version: "v3"
          )
        end

        # Get Custom Values
        def get_custom_values(location_id:, **_opts)
          request(
            method: :get,
            path: "/locations/#{location_id}/customValues",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Create Custom Value
        def create_custom_value(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/locations/#{location_id}/customValues",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get Custom Value
        def get_custom_value(location_id:, id:, **_opts)
          request(
            method: :get,
            path: "/locations/#{location_id}/customValues/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Update Custom Value
        def update_custom_value(location_id:, id:, body:, **_opts)
          request(
            method: :put,
            path: "/locations/#{location_id}/customValues/#{id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete Custom Value
        def delete_custom_value(location_id:, id:, **_opts)
          request(
            method: :delete,
            path: "/locations/#{location_id}/customValues/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Fetch Timezones
        #
        # Fetch the available timezones
        def get_timezones(location_id:, **_opts)
          request(
            method: :get,
            path: "/locations/#{location_id}/timezones",
            security: %w[bearer Location-Access],
            version: "v3"
          )
        end

        # GET all or email/sms templates
        def get_all_or_email_sms_templates(location_id:, deleted: nil, skip: nil, limit: nil, type: nil, origin_id: nil, **_opts)
          request(
            method: :get,
            path: "/locations/#{location_id}/templates",
            security: ["bearer"],
            params: { "deleted" => deleted, "skip" => skip, "limit" => limit, "type" => type, "originId" => origin_id }.compact,
            version: "v3"
          )
        end

        # DELETE an email/sms template
        def delete_an_email_sms_template(location_id:, id:, **_opts)
          request(
            method: :delete,
            path: "/locations/#{location_id}/templates/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Create Sub-Account (Formerly Location)
        #
        # <div>
        #                   <p>Create a new Sub-Account (Formerly Location) based on the data provided</p>
        #                   <div>
        # <span>
        #                      :::info
        #  This feature is only available on Agency Pro ($497) plan.
        #  :::
        #  </span>
        #                   </div>
        #                 </div>
        #
        def create_location(body:, **_opts)
          request(
            method: :post,
            path: "/locations/",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Get Conversation Channel
        #
        # Get the conversation channel providers configured for a location by type (SMS or Email)
        def get_conversation_channel(location_id:, type:, **_opts)
          request(
            method: :get,
            path: "/locations/#{location_id}/conversationChannels/#{type}",
            security: ["Location-Access"],
            version: "v3"
          )
        end
      end
    end
  end
end
