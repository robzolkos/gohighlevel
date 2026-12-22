# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/emails-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Emails
        CreateTemplatePublicV2BodyDto = Data.define(:name, :editor_type, :editor_content, :parent_folder_id, :subject_line, :from_name, :from_email, :preview_text, :user_id)
      end
    end
  end
end
