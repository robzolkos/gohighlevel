# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/ad-manager.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module AdManager
      CreateLeadFormDto = Data.define(:type, :name, :location_id, :greeting_card, :questions, :question_page_headline, :privacy_policy_link, :privacy_policy_text, :custom_disclaimer, :thank_you_page)
    end
  end
end
