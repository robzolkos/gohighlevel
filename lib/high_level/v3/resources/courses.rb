# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/courses-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class Courses < HighLevel::Resources::Base
        # Import Courses
        #
        # Import Courses through public channels
        def import_courses(body:, **_opts)
          request(
            method: :post,
            path: "/courses/courses-exporter/public/import",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end
      end
    end
  end
end
