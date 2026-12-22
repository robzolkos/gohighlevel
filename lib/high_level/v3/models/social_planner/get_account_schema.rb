# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/social-planner-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module SocialPlanner
        GetAccountSchema = Data.define(:id, :oauth_id, :profile_id, :name, :platform, :type, :expire, :is_expired, :meta)
      end
    end
  end
end
