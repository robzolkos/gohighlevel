# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/custom-fields-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module CustomFields
        ICustomField = Data.define(:location_id, :name, :description, :placeholder, :show_in_forms, :options, :accepted_formats, :id, :object_key, :data_type, :parent_id, :field_key, :allow_custom_option, :max_file_limit, :date_added, :date_updated)
      end
    end
  end
end
