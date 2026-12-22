# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/blogs-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Blogs
        BlogPostResponseDto = Data.define(:categories, :tags, :archived, :id, :title, :description, :image_url, :status, :image_alt_text, :url_slug, :canonical_link, :author, :published_at, :updated_at)
      end
    end
  end
end
