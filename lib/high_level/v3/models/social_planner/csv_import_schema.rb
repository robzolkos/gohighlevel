# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/social-planner-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module SocialPlanner
        CsvImportSchema = Data.define(:id, :location_id, :file_name, :account_ids, :file, :status, :count, :created_by, :trace_id, :origin_id, :approver, :created_at, :csv_file_type, :media_optimization, :apply_watermark, :channel, :updated_at)
      end
    end
  end
end
