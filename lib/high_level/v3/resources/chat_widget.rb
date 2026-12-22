# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/chat-widget-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class ChatWidget < HighLevel::Resources::Base
        # List Chat Widgets
        #
        # Returns chat widgets for the sub-account with pagination and optional filters.
        def list_chat_widget(location_id: nil, offset: nil, limit: nil, chat_type: nil, exclude_chat_type: nil, voice_ai_agent_id: nil, all_in_one_chat_types: nil, **_opts)
          request(
            method: :get,
            path: "/chat-widget/list",
            security: ["Location-Access"],
            params: { "locationId" => location_id, "offset" => offset, "limit" => limit, "chatType" => chat_type, "excludeChatType" => exclude_chat_type, "voiceAiAgentId" => voice_ai_agent_id, "allInOneChatTypes" => all_in_one_chat_types }.compact,
            version: "v3"
          )
        end

        # Get Chat Widget
        #
        # Returns a single chat widget by ID.
        def get_chat_widget(id:, location_id:, **_opts)
          request(
            method: :get,
            path: "/chat-widget/data/#{location_id}/#{id}",
            security: ["Location-Access"],
            version: "v3"
          )
        end

        # Update Chat Widget
        #
        # Full update of a chat widget resource.
        def update_chat_widget(id:, location_id:, body:, **_opts)
          request(
            method: :put,
            path: "/chat-widget/data/#{location_id}/#{id}",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # Patch Chat Widget
        #
        # Partial update of a chat widget resource.
        def patch_chat_widget(id:, location_id:, body:, **_opts)
          request(
            method: :patch,
            path: "/chat-widget/data/#{location_id}/#{id}",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # Get Widget Config
        #
        # Returns widget configuration by ID.
        def get_widget(id:, version: nil, **_opts)
          request(
            method: :get,
            path: "/chat-widget/public/config/#{id}",
            security: [],
            params: { "version" => version }.compact,
            version: "v3"
          )
        end

        # Delete Chat Widget
        #
        # Soft-deletes a chat widget. If it was the default, another widget may be promoted.
        def delete(id:, location_id:, **_opts)
          request(
            method: :delete,
            path: "/chat-widget/#{location_id}/#{id}",
            security: ["Location-Access"],
            version: "v3"
          )
        end

        # Clone Chat Widget
        #
        # Creates a copy of an existing chat widget in the same sub-account.
        def clone_chat_widget(body:, **_opts)
          request(
            method: :post,
            path: "/chat-widget/clone",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # Create Chat Widget
        #
        # Creates a new chat widget for the given sub-account.
        def create_chat_widget(body:, **_opts)
          request(
            method: :post,
            path: "/chat-widget/",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end
      end
    end
  end
end
