# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/social-planner-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module SocialPlanner
        CommentItemDto = Data.define(:id, :platform, :platform_comment_id, :platform_parent_id, :platform_post_id, :post_id, :origin_id, :is_parent_thread, :is_post, :content, :attachments, :author, :level, :like_count, :reaction_count, :reply_count, :share_count, :repost_count, :quote_count, :preview_link, :is_read, :is_deleted, :is_edited, :published_at, :created_at, :updated_at)
      end
    end
  end
end
