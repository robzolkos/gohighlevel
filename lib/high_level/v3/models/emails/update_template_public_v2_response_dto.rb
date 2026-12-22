# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/emails-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Emails
        UpdateTemplatePublicV2ResponseDto = Data.define(:id, :name, :archived, :from_name, :from_email, :subject_line, :preview_text, :preview_url, :editor_type, :is_plain_text, :parent_folder_id, :updated_at, :created_at, :trace_id)
      end
    end
  end
end
