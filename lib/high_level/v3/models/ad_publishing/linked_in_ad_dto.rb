# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/ad-publishing-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module AdPublishing
        LinkedInAdDto = Data.define(:id, :name, :introductory_text, :destination_url, :call_to_action_label, :destination_form_id, :content_reference_string, :media, :ad_campaign_id, :ad_id, :headline, :publishing_status, :ad_campaign_group_id, :description, :meta, :linked_in_error)
      end
    end
  end
end
