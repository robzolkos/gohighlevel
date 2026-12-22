# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/locations-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Locations
        CustomFieldSchema = Data.define(:id, :name, :field_key, :placeholder, :data_type, :position, :picklist_options, :picklist_image_options, :is_allowed_custom_option, :is_multi_file_allowed, :max_file_limit, :location_id, :model)
      end
    end
  end
end
