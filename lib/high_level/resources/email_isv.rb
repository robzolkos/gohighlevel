# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/email-isv.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Resources
    class EmailIsv < Base
      # Email Verification
      #
      # Verify Email
      def verify_email(body:, location_id: nil, **_opts)
        request(
          method: :post,
          path: "/email/verify",
          security: ["Location-Access"],
          params: { "locationId" => location_id }.compact,
          body: body
        )
      end
    end
  end
end
