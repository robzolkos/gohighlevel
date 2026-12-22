# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/users-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Users
        FilterByEmailDto = Data.define(:company_id, :emails, :deleted, :skip, :limit, :projection)
      end
    end
  end
end
