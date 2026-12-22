# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/knowledge-base.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module KnowledgeBase
      GetAllKnowledgeBasesPaginatedDataDto = Data.define(:knowledge_bases, :active_count, :has_more, :last_knowledge_base_id)
    end
  end
end
