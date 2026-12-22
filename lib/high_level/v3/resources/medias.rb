# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/medias-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class Medias < HighLevel::Resources::Base
        # Get List of Files/ Folders
        #
        # Fetches list of files and folders from the media storage
        def fetch_media_content(offset: nil, limit: nil, sort_by: nil, sort_order: nil, type: nil, query: nil, alt_type: nil, alt_id: nil, parent_id: nil, fetch_all: nil, **_opts)
          request(
            method: :get,
            path: "/medias/files",
            security: ["Location-Access"],
            params: { "offset" => offset, "limit" => limit, "sortBy" => sort_by, "sortOrder" => sort_order, "type" => type, "query" => query, "altType" => alt_type, "altId" => alt_id, "parentId" => parent_id, "fetchAll" => fetch_all }.compact,
            version: "v3"
          )
        end

        # Upload File into Media Storage
        #
        # If hosted is set to true then fileUrl is required. Else file is required. If adding a file, maximum allowed is 25 MB. For video files, the maximum allowed size is 500 MB.
        def upload_media_content(body:, **_opts)
          request(
            method: :post,
            path: "/medias/upload-file",
            security: ["Location-Access"],
            body: body,
            multipart: true,
            version: "v3"
          )
        end

        # Update File/ Folder
        #
        # Updates a single file or folder by ID
        def update_media_object(id:, body:, **_opts)
          request(
            method: :post,
            path: "/medias/#{id}",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # Delete File or Folder
        #
        # Deletes specific file or folder from the media storage
        def delete_media_content(id:, alt_type: nil, alt_id: nil, **_opts)
          request(
            method: :delete,
            path: "/medias/#{id}",
            security: ["Location-Access"],
            params: { "altType" => alt_type, "altId" => alt_id }.compact,
            version: "v3"
          )
        end

        # Create Folder
        #
        # Creates a new folder in the media storage
        def create_media_folder(body:, **_opts)
          request(
            method: :post,
            path: "/medias/folder",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # Bulk Update Files/ Folders
        #
        # Updates metadata or status of multiple files and folders
        def bulk_update_media_objects(body:, **_opts)
          request(
            method: :put,
            path: "/medias/update-files",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # Bulk Delete / Trash Files or Folders
        #
        # Soft-deletes or trashes multiple files and folders in a single request
        def bulk_delete_media_objects(body:, **_opts)
          request(
            method: :put,
            path: "/medias/delete-files",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end
      end
    end
  end
end
