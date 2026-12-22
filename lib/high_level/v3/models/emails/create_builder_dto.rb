# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/emails-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Emails
        CreateBuilderDto = Data.define(:location_id, :title, :type, :updated_by, :builder_version, :name, :parent_id, :template_data_url, :import_provider, :import_url, :template_source, :is_plain_text, :subject_line, :from_name, :from_email, :preview_text)
      end
    end
  end
end
