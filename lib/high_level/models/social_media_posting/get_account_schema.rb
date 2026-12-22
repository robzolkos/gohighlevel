# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/social-media-posting.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module SocialMediaPosting
      GetAccountSchema = Data.define(:id, :oauth_id, :profile_id, :name, :platform, :type, :expire, :is_expired, :meta)
    end
  end
end
