# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/contacts-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class Contacts < HighLevel::Resources::Base
        # Search Contacts
        #
        # Search contacts based on combinations of advanced filters. Documentation Link - https://doc.clickup.com/8631005/d/h/87cpx-158396/6e629989abe7fad
        def search_contacts_advanced(body:, **_opts)
          request(
            method: :post,
            path: "/contacts/search",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get Duplicate Contact
        #
        # Get Duplicate Contact.<br/><br/>If `Allow Duplicate Contact` is disabled under Settings, the global unique identifier will be used for searching the contact. If the setting is enabled, first priority for search is `email` and the second priority will be `phone`.
        def get_duplicate_contact(location_id: nil, number: nil, email: nil, **_opts)
          request(
            method: :get,
            path: "/contacts/search/duplicate",
            security: ["bearer"],
            params: { "locationId" => location_id, "number" => number, "email" => email }.compact,
            version: "v3"
          )
        end

        # Get all Tasks
        def get_all_tasks(contact_id:, **_opts)
          request(
            method: :get,
            path: "/contacts/#{contact_id}/tasks",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Create Task
        def create_task(contact_id:, body:, **_opts)
          request(
            method: :post,
            path: "/contacts/#{contact_id}/tasks",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get Task
        def get_task(contact_id:, task_id:, **_opts)
          request(
            method: :get,
            path: "/contacts/#{contact_id}/tasks/#{task_id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Update Task
        def update_task(contact_id:, task_id:, body:, **_opts)
          request(
            method: :put,
            path: "/contacts/#{contact_id}/tasks/#{task_id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete Task
        def delete_task(contact_id:, task_id:, **_opts)
          request(
            method: :delete,
            path: "/contacts/#{contact_id}/tasks/#{task_id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Update Task Completed
        def update_task_completed(contact_id:, task_id:, body:, **_opts)
          request(
            method: :put,
            path: "/contacts/#{contact_id}/tasks/#{task_id}/completed",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get Appointments for Contact
        def get_appointments_for_contact(contact_id:, **_opts)
          request(
            method: :get,
            path: "/contacts/#{contact_id}/appointments",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Add Tags
        def add_tags(contact_id:, body:, **_opts)
          request(
            method: :post,
            path: "/contacts/#{contact_id}/tags",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Remove Tags
        def remove_tags(contact_id:, body:, **_opts)
          request(
            method: :delete,
            path: "/contacts/#{contact_id}/tags",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get All Notes
        def get_all_notes(contact_id:, **_opts)
          request(
            method: :get,
            path: "/contacts/#{contact_id}/notes",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Create Note
        def create_note(contact_id:, body:, **_opts)
          request(
            method: :post,
            path: "/contacts/#{contact_id}/notes",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get Note
        def get_note(contact_id:, id:, **_opts)
          request(
            method: :get,
            path: "/contacts/#{contact_id}/notes/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Update Note
        def update_note(contact_id:, id:, body:, **_opts)
          request(
            method: :put,
            path: "/contacts/#{contact_id}/notes/#{id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete Note
        def delete_note(contact_id:, id:, **_opts)
          request(
            method: :delete,
            path: "/contacts/#{contact_id}/notes/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Update Contacts Tags
        #
        # Allows you to update tags to multiple contacts at once, you can add or remove tags from the contacts
        def create_association(type:, body:, **_opts)
          request(
            method: :post,
            path: "/contacts/bulk/tags/update/#{type}",
            security: [],
            body: body,
            version: "v3"
          )
        end

        # Add/Remove Contacts From Business
        #
        # Add/Remove Contacts From Business . Passing a `null` businessId will remove the businessId from the contacts
        def add_remove_contact_from_business(body:, **_opts)
          request(
            method: :post,
            path: "/contacts/bulk/business",
            security: [],
            body: body,
            version: "v3"
          )
        end

        # Get Contact
        #
        # Retrieves a contact by its unique identifier.
        def get_contact(contact_id:, **_opts)
          request(
            method: :get,
            path: "/contacts/#{contact_id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Update Contact
        #
        # Update a contact using contactId
        def update_contact(contact_id:, body:, **_opts)
          request(
            method: :put,
            path: "/contacts/#{contact_id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete Contact
        def delete_contact(contact_id:, **_opts)
          request(
            method: :delete,
            path: "/contacts/#{contact_id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Upsert Contact
        #
        # The Upsert API will adhere to the configuration defined under the "Allow Duplicate Contact" setting at the Location level. If the setting is configured to check both Email and Phone, the API will attempt to identify an existing contact based on the priority sequence specified in the setting, and will create or update the contact accordingly.<br/><br/>If two separate contacts already exist—one with the same email and another with the same phone—and an upsert request includes both the email and phone, the API will update the contact that matches the first field in the configured sequence, and ignore the second field to prevent duplication.
        def upsert_contact(body:, **_opts)
          request(
            method: :post,
            path: "/contacts/upsert",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get Contacts By BusinessId
        def get_contacts_by_business_id(business_id:, limit: nil, location_id: nil, skip: nil, query: nil, start_after: nil, **_opts)
          request(
            method: :get,
            path: "/contacts/business/#{business_id}",
            security: ["bearer"],
            params: { "limit" => limit, "locationId" => location_id, "skip" => skip, "query" => query, "startAfter" => start_after }.compact,
            version: "v3"
          )
        end

        # Add Followers
        def add_followers_contact(contact_id:, body:, **_opts)
          request(
            method: :post,
            path: "/contacts/#{contact_id}/followers",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Remove Followers
        def remove_followers_contact(contact_id:, body:, **_opts)
          request(
            method: :delete,
            path: "/contacts/#{contact_id}/followers",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Add Contact to Campaign
        #
        # Add contact to Campaign
        def add_contact_to_campaign(contact_id:, campaign_id:, body:, **_opts)
          request(
            method: :post,
            path: "/contacts/#{contact_id}/campaigns/#{campaign_id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Remove Contact From Campaign
        def remove_contact_from_campaign(contact_id:, campaign_id:, **_opts)
          request(
            method: :delete,
            path: "/contacts/#{contact_id}/campaigns/#{campaign_id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Remove Contact From Every Campaign
        #
        # Removes the contact from every campaign it is enrolled in.
        def remove_contact_from_every_campaign(contact_id:, **_opts)
          request(
            method: :delete,
            path: "/contacts/#{contact_id}/campaigns/remove-all",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Add Contact to Workflow
        def add_contact_to_workflow(contact_id:, workflow_id:, body:, **_opts)
          request(
            method: :post,
            path: "/contacts/#{contact_id}/workflow/#{workflow_id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete Contact from Workflow
        def delete_contact_from_workflow(contact_id:, workflow_id:, body:, **_opts)
          request(
            method: :delete,
            path: "/contacts/#{contact_id}/workflow/#{workflow_id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Create Contact
        #
        # Create a new contact
        def create_contact(body:, **_opts)
          request(
            method: :post,
            path: "/contacts/",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end
      end
    end
  end
end
