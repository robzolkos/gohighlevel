# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/social-planner-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module SocialPlanner
        SearchPostDto = Data.define(:type, :accounts, :skip, :limit, :from_date, :to_date, :include_users, :post_type)
      end
    end
  end
end
