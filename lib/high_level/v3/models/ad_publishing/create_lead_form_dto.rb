# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/ad-publishing-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module AdPublishing
        CreateLeadFormDto = Data.define(:type, :name, :location_id, :greeting_card, :questions, :question_page_headline, :privacy_policy_link, :privacy_policy_text, :custom_disclaimer, :thank_you_page, :is_draft, :draft_form_id, :locale)
      end
    end
  end
end
