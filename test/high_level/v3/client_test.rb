# frozen_string_literal: true

require "test_helper"

module HighLevel
  module V3
    class ClientTest < Minitest::Test
      BASE = "https://services.leadconnectorhq.com"
      JSON_HEADERS = { "Content-Type" => "application/json" }.freeze

      def setup
        @client = HighLevel::Client.new(private_integration_token: "pit-xyz")
      end

      def test_accessors_return_memoized_v3_resources
        RESOURCE_REGISTRY.each do |name, klass|
          assert_respond_to @client.v3, name
          assert_instance_of klass, @client.v3.public_send(name)
        end
        assert_same @client.v3.contacts, @client.v3.contacts
        refute_same @client.contacts, @client.v3.contacts
      end

      def test_unknown_resources_raise
        refute_respond_to @client.v3, :nonsense
        assert_raises(NoMethodError) { @client.v3.nonsense }
      end

      def test_registry_matches_the_committed_resource_files
        files = Dir.glob(File.expand_path("../../../lib/high_level/v3/resources/*.rb", __dir__))

        assert_equal files.map { |path| File.basename(path, ".rb").to_sym }.sort, RESOURCE_REGISTRY.keys.sort
      end

      def test_v3_and_original_methods_send_their_own_version
        stub_request(:get, "#{BASE}/contacts/c-1").to_return(status: 200, body: "{}", headers: JSON_HEADERS)

        @client.v3.contacts.get_contact(contact_id: "c-1")
        @client.contacts.get_contact(contact_id: "c-1")

        assert_requested :get, "#{BASE}/contacts/c-1", headers: { "Version" => "v3" }, times: 1
        assert_requested :get, "#{BASE}/contacts/c-1", headers: { "Version" => "2021-07-28" }, times: 1
      end

      def test_v3_endpoints_can_require_a_dated_version
        stub_request(:any, /.*/).to_return(status: 200, body: "{}", headers: JSON_HEADERS)

        HighLevel::Client.new(private_integration_token: "pit-xyz", api_version: "2099-01-01")
                         .v3.ad_publishing.fb_get_current_user(location_id: "loc-1")

        assert_requested :get, %r{/ad-publishing/facebook/me}, headers: { "Version" => "2021-07-28" }
      end

      def test_errors_are_mapped
        stub_request(:get, "#{BASE}/contacts/missing").to_return(status: 404, body: "{}", headers: JSON_HEADERS)

        assert_raises(NotFoundError) { @client.v3.contacts.get_contact(contact_id: "missing") }
      end

      def test_uploads_are_multipart_and_versioned
        stub_request(:post, "#{BASE}/medias/upload-file").to_return(status: 200, body: "{}", headers: JSON_HEADERS)

        @client.v3.medias.upload_media_content(body: { name: "Logo" })

        assert_requested(:post, "#{BASE}/medias/upload-file", headers: { "Version" => "v3" }) do |request|
          request.headers["Content-Type"].start_with?("multipart/form-data")
        end
      end
    end
  end
end
