# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/emails-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Emails
        ScheduleCampaignAbTestConfigPublicV2Dto = Data.define(:test_type, :test_duration, :variation_count, :test_size, :winning_criteria, :variations)
      end
    end
  end
end
