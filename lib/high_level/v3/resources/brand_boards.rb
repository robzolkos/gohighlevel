# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/brand-boards-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class BrandBoards < HighLevel::Resources::Base
        # List Brand Voices
        #
        # Get list of brand voices for a location
        def list_brand_voices(location_id:, limit: nil, offset: nil, search: nil, deleted: nil, **_opts)
          request(
            method: :get,
            path: "/brand-boards/locations/#{location_id}/brand-voices",
            security: ["Location-Access"],
            params: { "limit" => limit, "offset" => offset, "search" => search, "deleted" => deleted }.compact,
            version: "v3"
          )
        end

        # Create Brand Voice
        #
        # Create a brand voice for a location
        def create_brand_voice(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/brand-boards/locations/#{location_id}/brand-voices",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # Get Brand Voice
        #
        # Get a brand voice by ID
        def get_brand_voice(location_id:, brand_voice_id:, **_opts)
          request(
            method: :get,
            path: "/brand-boards/locations/#{location_id}/brand-voices/#{brand_voice_id}",
            security: ["Location-Access"],
            version: "v3"
          )
        end

        # Update Brand Voice
        #
        # Update a brand voice by ID
        def update_brand_voice(location_id:, brand_voice_id:, body:, **_opts)
          request(
            method: :patch,
            path: "/brand-boards/locations/#{location_id}/brand-voices/#{brand_voice_id}",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # Delete Brand Voice
        #
        # Delete a brand voice by ID
        def delete_brand_voice(location_id:, brand_voice_id:, **_opts)
          request(
            method: :delete,
            path: "/brand-boards/locations/#{location_id}/brand-voices/#{brand_voice_id}",
            security: ["Location-Access"],
            version: "v3"
          )
        end

        # Set Default Brand Voice
        #
        # Set a brand voice as the default for a location. The previous default will be unset.
        def set_default_brand_voice(location_id:, brand_voice_id:, **_opts)
          request(
            method: :post,
            path: "/brand-boards/locations/#{location_id}/brand-voices/#{brand_voice_id}/default",
            security: ["Location-Access"],
            version: "v3"
          )
        end

        # Get Brand Boards
        #
        # Retrieves all Brand Boards for a specific location
        def get_brand_boards_by_location(location_id:, limit: nil, offset: nil, search: nil, deleted: nil, **_opts)
          request(
            method: :get,
            path: "/brand-boards/#{location_id}",
            security: ["Location-Access"],
            params: { "limit" => limit, "offset" => offset, "search" => search, "deleted" => deleted }.compact,
            version: "v3"
          )
        end

        # Get Brand Board
        #
        # Retrieves a specific Brand Board by its ID
        def get_brand_board_by_id(location_id:, id:, **_opts)
          request(
            method: :get,
            path: "/brand-boards/#{location_id}/#{id}",
            security: ["Location-Access"],
            version: "v3"
          )
        end

        # Update a Brand Board
        #
        # Updates an existing Brand Board
        def update_brand_board(location_id:, id:, body:, **_opts)
          request(
            method: :patch,
            path: "/brand-boards/#{location_id}/#{id}",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # Delete a Brand Board
        #
        # Deletes a Brand Board
        def delete_brand_board(location_id:, id:, **_opts)
          request(
            method: :delete,
            path: "/brand-boards/#{location_id}/#{id}",
            security: ["Location-Access"],
            version: "v3"
          )
        end

        # Create a new brand board
        #
        # Creates a new brand board with logos, colors, and fonts
        def create_brand_board(body:, **_opts)
          request(
            method: :post,
            path: "/brand-boards/",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end
      end
    end
  end
end
