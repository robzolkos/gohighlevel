# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/emails-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Emails
        GetBulkActionCampaignPublicV2ResponseDto = Data.define(:id, :source, :source_id, :name, :status, :schedule_type, :from_name, :from_email, :subject, :reply_to_address, :preview_text, :editor_type, :is_plain_text, :editor_content_url, :deleted, :created_at, :updated_at, :completed_at, :trace_id)
      end
    end
  end
end
