# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/custom-fields.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module CustomFields
      CreateCustomFieldsDto = Data.define(:location_id, :name, :description, :placeholder, :show_in_forms, :options, :accepted_formats, :data_type, :field_key, :object_key, :max_file_limit, :allow_custom_option, :parent_id)
    end
  end
end
