# frozen_string_literal: true

module HighLevel
  module V3
    # Resource accessors for the v3 API: +client.v3.contacts+,
    # +client.v3.chat_widget+, and so on (see +V3::RESOURCE_REGISTRY+).
    # Requests go through the parent client, so credentials, token refresh,
    # error handling and instrumentation all work the same way.
    class Client
      include ResourceAccessors

      # @param client [HighLevel::Client] the client to send requests through
      def initialize(client)
        @client = client
      end

      private

      def resource_registry = RESOURCE_REGISTRY

      def build_resource(klass) = klass.new(@client)
    end
  end
end
