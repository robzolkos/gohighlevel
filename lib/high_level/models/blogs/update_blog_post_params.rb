# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/blogs.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module Blogs
      UpdateBlogPostParams = Data.define(:title, :location_id, :blog_id, :image_url, :description, :raw_html, :status, :image_alt_text, :categories, :tags, :author, :url_slug, :canonical_link, :published_at)
    end
  end
end
