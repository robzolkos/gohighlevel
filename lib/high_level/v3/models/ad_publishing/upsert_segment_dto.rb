# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/ad-publishing-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module AdPublishing
        UpsertSegmentDto = Data.define(:name, :description, :members, :status, :type, :id, :membership_status, :rule_based_user_list, :membership_life_span, :seed_user_list_ids, :country_codes, :expansion_level)
      end
    end
  end
end
