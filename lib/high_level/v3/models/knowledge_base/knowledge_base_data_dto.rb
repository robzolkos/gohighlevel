# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/knowledge-base-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module KnowledgeBase
        KnowledgeBaseDataDto = Data.define(:id, :name, :name_lower_case, :location_id, :kb_metadata, :deleted, :created_at, :updated_at)
      end
    end
  end
end
