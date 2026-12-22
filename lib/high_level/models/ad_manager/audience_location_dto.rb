# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/ad-manager.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module AdManager
      AudienceLocationDto = Data.define(:key, :name, :type, :selection_type, :radius, :radius_unit, :geometry)
    end
  end
end
