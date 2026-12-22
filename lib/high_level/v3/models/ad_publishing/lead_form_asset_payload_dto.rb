# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/ad-publishing-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module AdPublishing
        LeadFormAssetPayloadDto = Data.define(:resource_name, :headline, :description, :business_name, :privacy_policy_url, :fields, :call_to_action_type, :call_to_action_description, :background_image_asset, :desired_intent, :custom_question_fields, :post_submit_headline, :post_submit_description, :post_submit_call_to_action_type, :final_urls)
      end
    end
  end
end
