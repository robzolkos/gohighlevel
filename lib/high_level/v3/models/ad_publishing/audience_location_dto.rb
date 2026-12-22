# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/ad-publishing-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module AdPublishing
        AudienceLocationDto = Data.define(:key, :name, :type, :selection_type, :radius, :radius_unit, :geometry)
      end
    end
  end
end
