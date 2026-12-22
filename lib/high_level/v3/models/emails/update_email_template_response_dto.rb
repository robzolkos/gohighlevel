# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/emails-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Emails
        UpdateEmailTemplateResponseDto = Data.define(:ok, :id, :name, :archived, :builder_version, :from_name, :from_email, :subject_line, :preview_text, :preview_url, :type, :last_updated, :created_at, :is_plain_text, :field_defaults)
      end
    end
  end
end
