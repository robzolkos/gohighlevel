# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/surveys-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class Surveys < HighLevel::Resources::Base
        # Get Surveys Submissions
        def get_surveys_submissions(location_id: nil, page: nil, limit: nil, survey_id: nil, q: nil, start_at: nil, end_at: nil, **_opts)
          request(
            method: :get,
            path: "/surveys/submissions",
            security: ["bearer"],
            params: { "locationId" => location_id, "page" => page, "limit" => limit, "surveyId" => survey_id, "q" => q, "startAt" => start_at, "endAt" => end_at }.compact,
            version: "v3"
          )
        end

        # Get Surveys
        def get_surveys(location_id: nil, skip: nil, limit: nil, type: nil, **_opts)
          request(
            method: :get,
            path: "/surveys/",
            security: ["bearer"],
            params: { "locationId" => location_id, "skip" => skip, "limit" => limit, "type" => type }.compact,
            version: "v3"
          )
        end
      end
    end
  end
end
