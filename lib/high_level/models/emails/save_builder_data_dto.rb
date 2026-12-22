# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/emails.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module Emails
      SaveBuilderDataDto = Data.define(:location_id, :template_id, :updated_by, :dnd, :html, :editor_type, :preview_text, :is_plain_text)
    end
  end
end
