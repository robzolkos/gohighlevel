# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/social-planner-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module SocialPlanner
        CsvMediaResponseSchema = Data.define(:url, :type, :size, :width, :height, :aspect_ratio, :duration, :format, :video_codec_name, :frame_rate, :audio_codec_name, :audio_channels, :display_aspect_ratio, :frames, :selected_poster, :error, :instagram_error, :gmb_error, :facebook_error, :linkedin_error, :twitter_error, :tiktok_error, :tiktok_business_error, :invalid_error)
      end
    end
  end
end
