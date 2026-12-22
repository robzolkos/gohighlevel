# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/locations-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Locations
        CreateCustomFieldsDto = Data.define(:name, :data_type, :placeholder, :accepted_format, :is_multiple_file, :max_number_of_files, :text_box_list_options, :position, :model)
      end
    end
  end
end
