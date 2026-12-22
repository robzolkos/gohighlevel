# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/knowledge-base-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module KnowledgeBase
        GetAllKnowledgeBasesPaginatedDataDto = Data.define(:knowledge_bases, :active_count, :has_more, :last_knowledge_base_id)
      end
    end
  end
end
