# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/custom-fields-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class CustomFields < HighLevel::Resources::Base
        # Get Custom Field / Folder By Id
        #
        # <div>
        # <p> Get Custom Field / Folder By Id.</p>
        #  </div>
        #  :::info
        #  Only supports Custom Objects and Company (Business) today. Will be extended to other Standard Objects in the future.
        #  :::
        def get_custom_field_by_id(id:, **_opts)
          request(
            method: :get,
            path: "/custom-fields/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Update Custom Field By Id
        #
        # <div>
        #  <p> Update Custom Field By Id </p>
        #  </div>
        #  :::info
        #  Only supports Custom Objects and Company (Business) today. Will be extended to other Standard Objects in the future.
        #  :::
        def update_custom_field(id:, body:, **_opts)
          request(
            method: :put,
            path: "/custom-fields/#{id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete Custom Field By Id
        #
        # <div>
        #  <p> Delete Custom Field By Id </p>
        #  </div>
        #  :::info
        #  Only supports Custom Objects and Company (Business) today. Will be extended to other Standard Objects in the future.
        #  :::
        def delete_custom_field(id:, **_opts)
          request(
            method: :delete,
            path: "/custom-fields/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Get Custom Fields By Object Key
        #
        # <div>
        #  <p> Get Custom Fields By Object Key </p>
        #  </div>
        #  :::info
        #  Only supports Custom Objects and Company (Business) today. Will be extended to other Standard Objects in the future.
        #  :::
        def get_custom_fields_by_object_key(object_key:, location_id: nil, **_opts)
          request(
            method: :get,
            path: "/custom-fields/object-key/#{object_key}",
            security: ["bearer"],
            params: { "locationId" => location_id }.compact,
            version: "v3"
          )
        end

        # Create Custom Field Folder
        #
        # <div>
        #  <p> Create Custom Field Folder </p>
        #  </div>
        #  :::info
        #  Only supports Custom Objects and Company (Business) today. Will be extended to other Standard Objects in the future.
        #  :::
        def create_custom_field_folder(body:, **_opts)
          request(
            method: :post,
            path: "/custom-fields/folder",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Update Custom Field Folder Name
        #
        # <div>
        #  <p> Create Custom Field Folder </p>
        #  </div>
        #  :::info
        #  Only supports Custom Objects and Company (Business) today. Will be extended to other Standard Objects in the future.
        #  :::
        def update_custom_field_folder(id:, body:, **_opts)
          request(
            method: :put,
            path: "/custom-fields/folder/#{id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete Custom Field Folder
        #
        # <div>
        # <p> Create Custom Field Folder </p>
        #  </div>
        #  :::info
        #  Only supports Custom Objects and Company (Business) today. Will be extended to other Standard Objects in the future.
        #  :::
        def delete_custom_field_folder(id:, location_id: nil, **_opts)
          request(
            method: :delete,
            path: "/custom-fields/folder/#{id}",
            security: ["bearer"],
            params: { "locationId" => location_id }.compact,
            version: "v3"
          )
        end

        # Create Custom Field
        #
        # <div>
        # <p> Create Custom Field </p>
        #  </div>
        #  :::info
        #  Only supports Custom Objects and Company (Business) today. Will be extended to other Standard Objects in the future.
        #  :::
        def create_custom_field(body:, **_opts)
          request(
            method: :post,
            path: "/custom-fields/",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end
      end
    end
  end
end
