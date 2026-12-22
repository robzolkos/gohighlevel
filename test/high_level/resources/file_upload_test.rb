# frozen_string_literal: true

require "test_helper"
require "stringio"

module HighLevel
  module Resources
    class FileUploadTest < Minitest::Test
      BASE = "https://services.leadconnectorhq.com"
      JSON_HEADERS = { "Content-Type" => "application/json" }.freeze

      def test_uploads_are_sent_as_multipart
        stub_request(:post, "#{BASE}/medias/upload-file").to_return(status: 200, body: "{}", headers: JSON_HEADERS)

        private_client.medias.upload_media_content(body: { file: file, name: "Logo" })

        assert_requested(:post, "#{BASE}/medias/upload-file") { |request| multipart_with_file?(request) }
      end

      def test_upload_endpoints_use_multipart_without_a_file
        stub_request(:post, "#{BASE}/medias/upload-file").to_return(status: 200, body: "{}", headers: JSON_HEADERS)

        private_client.medias.upload_media_content(body: { hosted: "true", fileUrl: "https://example.com/a.png" })

        assert_requested(:post, "#{BASE}/medias/upload-file") do |request|
          request.headers["Content-Type"].start_with?("multipart/form-data") && request.body.include?("a.png")
        end
      end

      def test_upload_is_resent_in_full_after_a_token_refresh
        bodies = stub_unauthorized_then_ok("#{BASE}/medias/upload-file")

        oauth_client.medias.upload_media_content(body: { file: file, locationId: "loc-1" })

        assert_equal 2, bodies.size
        assert(bodies.all? { |body| body.include?("file contents") })
      end

      def test_json_body_identifies_the_location_to_refresh
        bodies = stub_unauthorized_then_ok("#{BASE}/contacts/")

        oauth_client.contacts.create_contact(body: { locationId: "loc-1" })

        assert_equal ['{"locationId":"loc-1"}'] * 2, bodies
      end

      private

      def file = Faraday::Multipart::FilePart.new(StringIO.new("file contents"), "text/plain", "logo.txt")

      def private_client = Client.new(private_integration_token: "pit-xyz")

      def oauth_client
        storage = Storage::Memory.new
        client = Client.new(client_id: "id-1", client_secret: "secret", session_storage: storage)
        storage.set_session("loc-1", { access_token: "old", refresh_token: "r-1", userType: "Location",
                                       expires_in: 3600 })
        stub_request(:post, "#{BASE}/oauth/token")
          .to_return(status: 200, body: { access_token: "new", refresh_token: "r-2", expires_in: 3600 }.to_json,
                     headers: JSON_HEADERS)
        client
      end

      def stub_unauthorized_then_ok(url)
        bodies = []
        stub_request(:post, url).to_return do |request|
          bodies << request.body
          { status: request.headers["Authorization"] == "Bearer new" ? 200 : 401, body: "{}", headers: JSON_HEADERS }
        end
        bodies
      end

      def multipart_with_file?(request)
        request.headers["Content-Type"].start_with?("multipart/form-data") &&
          request.body.include?('filename="logo.txt"') && request.body.include?("file contents")
      end
    end
  end
end
