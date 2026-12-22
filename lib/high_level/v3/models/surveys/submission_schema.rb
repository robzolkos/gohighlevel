# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/surveys-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Surveys
        SubmissionSchema = Data.define(:id, :contact_id, :created_at, :survey_id, :name, :email, :others)
      end
    end
  end
end
