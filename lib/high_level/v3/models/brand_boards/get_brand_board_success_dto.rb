# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/brand-boards-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module BrandBoards
        GetBrandBoardSuccessDto = Data.define(:id, :location_id, :name, :logos, :colors, :fonts, :default, :deleted, :parent_id, :folder_id, :origin_id, :meta, :missing_assets, :created_at, :updated_at)
      end
    end
  end
end
