# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/social-planner-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class SocialPlanner < HighLevel::Resources::Base
        # Get posts
        #
        # Get Posts
        def get_posts(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/#{location_id}/posts/list",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Create post
        #
        # Create posts for all supported platforms. It is possible to create customized posts per channel by using the same platform account IDs in a request and hitting the create post API multiple times with different summaries and account IDs per platform.
        #
        # The content and media limitations, as well as platform rate limiters corresponding to the respective platforms, are provided in the following reference link:
        #
        #   Link: [Platform Limitations](https://help.leadconnectorhq.com/support/solutions/articles/48001240003-social-planner-image-video-content-and-api-limitations "Social Planner Help")
        def create_post(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/#{location_id}/posts",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get post
        def get_post(location_id:, id:, **_opts)
          request(
            method: :get,
            path: "/social-media-posting/#{location_id}/posts/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Edit post
        #
        # Create posts for all supported platforms. It is possible to create customized posts per channel by using the same platform account IDs in a request and hitting the create post API multiple times with different summaries and account IDs per platform.
        #
        # The content and media limitations, as well as platform rate limiters corresponding to the respective platforms, are provided in the following reference link:
        #
        #   Link: [Platform Limitations](https://help.leadconnectorhq.com/support/solutions/articles/48001240003-social-planner-image-video-content-and-api-limitations "Social Planner Help")
        def edit_post(location_id:, id:, body:, **_opts)
          request(
            method: :put,
            path: "/social-media-posting/#{location_id}/posts/#{id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete Post
        def delete_post(location_id:, id:, **_opts)
          request(
            method: :delete,
            path: "/social-media-posting/#{location_id}/posts/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Bulk Delete Social Planner Posts
        #
        # Deletes multiple posts based on the provided list of post IDs.
        #                   This operation is useful for clearing up large numbers of posts efficiently.
        #
        # Note:
        #
        # 1.The maximum number of posts that can be deleted in a single request is '50'.
        #
        # 2.However, It will only get deleted in CRM database but still
        #                    it is recommended to be cautious of this operation.
        def bulk_delete_social_planner_posts(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/#{location_id}/posts/bulk-delete",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get Accounts
        #
        # Get list of accounts and groups
        def get_account(location_id:, **_opts)
          request(
            method: :get,
            path: "/social-media-posting/#{location_id}/accounts",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Delete Account
        #
        # Delete account and account from group
        def delete_account(location_id:, id:, company_id: nil, user_id: nil, **_opts)
          request(
            method: :delete,
            path: "/social-media-posting/#{location_id}/accounts/#{id}",
            security: ["bearer"],
            params: { "companyId" => company_id, "userId" => user_id }.compact,
            version: "v3"
          )
        end

        # Get Upload Status
        #
        # Get the status of all CSV imports for a location
        def get_upload_status(location_id:, skip: nil, limit: nil, include_users: nil, is_from_template: nil, user_id: nil, **_opts)
          request(
            method: :get,
            path: "/social-media-posting/#{location_id}/csv",
            security: ["bearer"],
            params: { "skip" => skip, "limit" => limit, "includeUsers" => include_users, "isFromTemplate" => is_from_template, "userId" => user_id }.compact,
            version: "v3"
          )
        end

        # Upload CSV
        #
        # Upload a CSV file containing social media posts for bulk scheduling
        def upload_csv(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/#{location_id}/csv",
            security: ["bearer"],
            body: body,
            multipart: true,
            version: "v3"
          )
        end

        # Set Accounts
        #
        # Set social media accounts for a CSV import to publish posts to
        def set_accounts(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/#{location_id}/set-accounts",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get CSV Post
        #
        # Get details of a specific CSV import including its posts
        def get_csv_post(location_id:, id:, skip: nil, limit: nil, **_opts)
          request(
            method: :get,
            path: "/social-media-posting/#{location_id}/csv/#{id}",
            security: ["bearer"],
            params: { "skip" => skip, "limit" => limit }.compact,
            version: "v3"
          )
        end

        # Start CSV Finalize
        #
        # Finalize a CSV import and schedule all posts for publishing
        def start_csv_finalize(location_id:, id:, body:, **_opts)
          request(
            method: :patch,
            path: "/social-media-posting/#{location_id}/csv/#{id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete CSV
        #
        # Delete a CSV import and all its associated posts
        def delete_csv(location_id:, id:, **_opts)
          request(
            method: :delete,
            path: "/social-media-posting/#{location_id}/csv/#{id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Delete CSV Post
        #
        # Delete a specific post from a CSV import
        def delete_csv_post(location_id:, post_id:, csv_id:, **_opts)
          request(
            method: :delete,
            path: "/social-media-posting/#{location_id}/csv/#{csv_id}/post/#{post_id}",
            security: ["bearer"],
            version: "v3"
          )
        end

        # Start OAuth Flow (Step 1 of 3)
        #
        # ## OAuth Connection Flow - Step 1: Initiate OAuth
        #
        # This is the first step in the 3-step OAuth flow to connect a social media account:
        #
        # 1. **Start OAuth** (this endpoint) → User authenticates with the platform
        # 2. **Get Accounts** → Retrieve available pages/channels to connect
        # 3. **Attach Account** → Connect the selected account to your location
        #
        # ### How to Use
        #
        # Open this API in a browser window (not via cURL) with the required query parameters. The user will be redirected to the platform's OAuth login screen.
        #
        # ### Receiving the OAuth Response
        #
        # After successful authentication, the OAuth window will post a message back to your application. Listen for this message to get the `accountId` needed for the next step.
        #
        # ```javascript
        # window.addEventListener('message', function(e) {
        #   if (e.data && e.data.page === 'social_media_posting') {
        #     const { actionType, page, platform, placement, accountId, reconnectAccounts } = e.data;
        #     // Use accountId for Step 2: GET /oauth/{locationId}/{platform}/accounts/{accountId}
        #   }
        # }, false);
        # ```
        #
        # ### Event Data Response
        #
        # | Field | Type | Example | Description |
        # |-------|------|---------|-------------|
        # | actionType | string | "close" | The action type |
        # | page | string | "social-media-posting" | Source page identifier |
        # | platform | string | "facebook" | The OAuth platform |
        # | placement | string | "placement" | Placement context |
        # | accountId | string | "658a9b6833b91e0ecb8f3958" | **Use this for Step 2** |
        # | reconnectAccounts | string[] | ["658a9b...", "efd2da..."] | Accounts that need reconnection |
        #
        # ### Next Step
        #
        # Use the `accountId` from the response to call:
        # ```
        # GET /social-media-posting/oauth/{locationId}/{platform}/accounts/{accountId}
        # ```
        #
        # ### Platform Notes
        #
        # - **bluesky**: Currently not supported, will return an error
        # - **tiktok-business**: Uses a separate business OAuth flow
        def start_oauth(platform:, location_id: nil, user_id: nil, page: nil, reconnect: nil, authorization: nil, **_opts)
          request(
            method: :get,
            path: "/social-media-posting/oauth/#{platform}/start",
            security: [],
            params: { "locationId" => location_id, "userId" => user_id, "page" => page, "reconnect" => reconnect }.compact,
            headers: { "Authorization" => authorization }.compact,
            version: "v3"
          )
        end

        # Get Available Accounts (Step 2 of 3)
        #
        # ## OAuth Connection Flow - Step 2: Get Available Accounts
        #
        # After completing OAuth authentication (Step 1), use this endpoint to retrieve the list of available pages, channels, or locations that can be connected.
        #
        # ### OAuth Flow Position
        #
        # 1. **Start OAuth** → User authenticates, returns `accountId`
        # 2. **Get Accounts** (this endpoint) → Lists available pages/channels to connect
        # 3. **Attach Account** → Connect the selected account
        #
        # ### What This Returns
        #
        # The response varies by platform:
        #
        # | Platform | Returns |
        # |----------|--------|
        # | **facebook** | List of Facebook Pages the user manages |
        # | **instagram** | List of Instagram Professional Accounts (linked to Facebook Pages) |
        # | **google** | Google Business Profile locations |
        # | **linkedin** | LinkedIn Pages and Profile |
        # | **tiktok** | TikTok Creator account info |
        # | **tiktok-business** | TikTok Business Center accounts |
        # | **youtube** | YouTube Channels |
        # | **pinterest** | Pinterest Business accounts and boards |
        # | **threads** | Threads profiles |
        #
        # ### Next Step
        #
        # From the response, select the account/page you want to connect and use its details in Step 3:
        # ```
        # POST /social-media-posting/oauth/{locationId}/{platform}/accounts/{accountId}
        # ```
        def get_oauth_accounts(location_id:, platform:, account_id:, search: nil, authorization: nil, **_opts)
          request(
            method: :get,
            path: "/social-media-posting/oauth/#{location_id}/#{platform}/accounts/#{account_id}",
            security: [],
            params: { "search" => search }.compact,
            headers: { "Authorization" => authorization }.compact,
            version: "v3"
          )
        end

        # Connect Account (Step 3 of 3)
        #
        # ## OAuth Connection Flow - Step 3: Connect the Account
        #
        # This is the final step in the OAuth flow. After retrieving available accounts (Step 2), use this endpoint to connect the selected account to your location.
        #
        # ### OAuth Flow Summary
        #
        # 1. **Start OAuth** → User authenticates with platform
        # 2. **Get Accounts** → Retrieved available pages/channels
        # 3. **Attach Account** (this endpoint) → Connect the selected account
        #
        # ### Request Body by Platform
        #
        # The request body structure varies depending on the platform:
        #
        # #### Facebook / Instagram
        # ```json
        # {
        #   "type": "page",
        #   "originId": "244405XXXXX11687",
        #   "name": "My Facebook Page",
        #   "avatar": "https://..." // optional
        # }
        # ```
        #
        # #### Google Business Profile
        # ```json
        # {
        #   "location": {
        #     "name": "locations/12345",
        #     "title": "My Business Location",
        #     "storeCode": "STORE123",
        #     "isVerified": "ChIJsZQpj1qbXjkRQNDUG4UUx6k"
        #   },
        #   "account": {
        #     "name": "accounts/12345",
        #     "accountName": "My Business Account",
        #     "type": "LOCATION_GROUP",
        #     "verificationState": "VERIFIED",
        #     "vettedState": "VETTED"
        #   }
        # }
        # ```
        #
        # #### LinkedIn
        # ```json
        # {
        #   "type": "page",
        #   "originId": "urn:li:organization:12345",
        #   "name": "My LinkedIn Page",
        #   "avatar": "https://..." // optional
        # }
        # ```
        #
        # #### TikTok
        # ```json
        # {
        #   "originId": "7234567890123456789",
        #   "name": "My TikTok Account",
        #   "avatar": "https://..." // optional
        # }
        # ```
        #
        # #### YouTube
        # ```json
        # {
        #   "originId": "UCxxxxxxxxxxxxxxxx",
        #   "name": "My YouTube Channel",
        #   "avatar": "https://..." // optional
        # }
        # ```
        #
        # #### Pinterest
        # ```json
        # {
        #   "originId": "123456789",
        #   "name": "My Pinterest Account",
        #   "avatar": "https://..." // optional
        # }
        # ```
        #
        # ### After Connection
        #
        # Once connected, the account will appear in your location's connected accounts and can be used for social media posting.
        def attach_oauth_accounts(location_id:, platform:, account_id:, body:, authorization: nil, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/oauth/#{location_id}/#{platform}/accounts/#{account_id}",
            security: [],
            headers: { "Authorization" => authorization }.compact,
            body: body,
            version: "v3"
          )
        end

        # Get categories by location id
        #
        # Retrieve all categories for a specific location with optional search and pagination
        def get_categories_location_id(location_id:, search_text: nil, limit: nil, skip: nil, **_opts)
          request(
            method: :get,
            path: "/social-media-posting/#{location_id}/categories",
            security: ["bearer"],
            params: { "searchText" => search_text, "limit" => limit, "skip" => skip }.compact,
            version: "v3"
          )
        end

        # Get categories by id
        #
        # Retrieve a specific category by its ID
        def get_categories_id(id:, location_id:, authorization: nil, **_opts)
          request(
            method: :get,
            path: "/social-media-posting/#{location_id}/categories/#{id}",
            security: ["bearer"],
            headers: { "Authorization" => authorization }.compact,
            version: "v3"
          )
        end

        # Get tags by location id
        #
        # Retrieve all tags for a specific location with optional search and pagination
        def get_tags_location_id(location_id:, search_text: nil, limit: nil, skip: nil, **_opts)
          request(
            method: :get,
            path: "/social-media-posting/#{location_id}/tags",
            security: ["bearer"],
            params: { "searchText" => search_text, "limit" => limit, "skip" => skip }.compact,
            version: "v3"
          )
        end

        # Get tags by ids
        #
        # Retrieve specific tags by their IDs
        def get_tags_by_ids(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/#{location_id}/tags/details",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Get Social Media Statistics
        #
        # Retrieve analytics data for multiple social media accounts. Supports custom date ranges for both the current period and a comparison period. If no date ranges are provided, defaults to the last 7 days (excluding today) with comparison to the previous 7 days.
        def get_statistics(body:, location_id: nil, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/statistics",
            security: ["bearer"],
            params: { "locationId" => location_id }.compact,
            body: body,
            version: "v3"
          )
        end

        # Get all categories with their queue status
        #
        # Returns categories with status: "available" (no queue), "in_queue" (active/paused queue), or "draft" (queue in draft).
        def fetch_available_categories(location_id: nil, skip: nil, limit: nil, q: nil, **_opts)
          request(
            method: :get,
            path: "/social-media-posting/category/queues/available-categories",
            security: ["bearer"],
            params: { "locationId" => location_id, "skip" => skip, "limit" => limit, "q" => q }.compact,
            version: "v3"
          )
        end

        # Create a new category queue
        #
        # Creates a queue in draft status for a category. Published posts are auto-added. Use update endpoint to activate.
        def create_queue(body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/category/queues",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Fetch category queues for a location
        #
        # Retrieves a paginated list of all category queues for a given location, excluding any that have been marked as deleted.
        def fetch_queues(body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/category/queues/list",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Fetch a category queue by ID
        #
        # Retrieves the details of a single category queue by its unique ID. The response includes a count of posts within the queue that have errors.
        def fetch_queue_by_id(queue_id:, location_id: nil, **_opts)
          request(
            method: :get,
            path: "/social-media-posting/category/queues/#{queue_id}",
            security: ["bearer"],
            params: { "locationId" => location_id }.compact,
            version: "v3"
          )
        end

        # Update queue settings or status
        #
        # Updates queue status (active/paused/deleted), time slots, or skip dates.
        def update_queue(queue_id:, body:, **_opts)
          request(
            method: :put,
            path: "/social-media-posting/category/queues/#{queue_id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Fetch items from a queue
        #
        # Returns paginated queue items. Pass sessionId to get draft items from an edit session instead of live items.
        def fetch_queue_items(queue_id:, body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/category/queues/#{queue_id}/items",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Start or resume an edit session
        #
        # Creates a draft copy of queue items for editing. Changes are staged until saved or discarded.
        def start_edit_session(queue_id:, body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/category/queues/#{queue_id}/edit/start",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Save edit session changes
        #
        # Applies all staged changes to the live queue and closes the edit session.
        def save_edit_session(queue_id:, body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/category/queues/#{queue_id}/edit/save",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Discard edit session changes
        #
        # Cancels the edit session and deletes all staged changes without affecting the live queue.
        def discard_edit_session(queue_id:, body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/category/queues/#{queue_id}/edit/discard",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Fetch calendar view for an edit session
        #
        # Retrieves a calendar preview of scheduled posts based on draft items within an edit session. This shows how posts would be scheduled if changes were saved.
        def fetch_edit_session_calendar(queue_id:, body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/category/queues/#{queue_id}/edit/calendar",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Fetch slot information for queue items
        #
        # Returns paginated slot information (scheduledDateTime, isSkipped) for queue items. Pass sessionId to get slots for draft items, or omit for live items. Call this after mutations to refresh slot data.
        def fetch_slots(queue_id:, body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/category/queues/#{queue_id}/slots",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Update an item in a queue
        #
        # Updates the content or variations of a specific item within a category queue.
        def update_queue_item(queue_id:, item_id:, body:, **_opts)
          request(
            method: :put,
            path: "/social-media-posting/category/queues/#{queue_id}/items/#{item_id}",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete an item from a queue
        #
        # Deletes an item from a specific category queue.
        def delete_queue_item(queue_id:, item_id:, location_id: nil, session_id: nil, **_opts)
          request(
            method: :delete,
            path: "/social-media-posting/category/queues/#{queue_id}/items/#{item_id}",
            security: ["bearer"],
            params: { "locationId" => location_id, "sessionId" => session_id }.compact,
            version: "v3"
          )
        end

        # Get scheduled posts calendar view
        #
        # Returns scheduled posts from active queues within a date range. Supports filtering by categories and accounts.
        def fetch_calendar_list(body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/category/queues/list/calendar",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Delete an active post and schedule the next one
        #
        # Deletes a post that is currently scheduled and automatically triggers the scheduling of the next available post in the queue.
        def delete_current_active_post_and_schedule_next(post_id:, location_id: nil, **_opts)
          request(
            method: :delete,
            path: "/social-media-posting/category/queues/#{post_id}/active-post",
            security: ["bearer"],
            params: { "locationId" => location_id }.compact,
            version: "v3"
          )
        end

        # Reset an item in a queue
        #
        # Resets a specific queue item to its original state, discarding any modifications made.
        def reset_queue_item(queue_id:, item_id:, body:, **_opts)
          request(
            method: :put,
            path: "/social-media-posting/category/queues/#{queue_id}/items/#{item_id}/reset",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Clone a queue item
        #
        # Duplicates an existing queue item at a specified order position. Requires an active edit session.
        def clone_queue_item(queue_id:, item_id:, body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/category/queues/#{queue_id}/items/#{item_id}/clone",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Create a new item in the queue
        #
        # Adds a new post item to a queue. Use sessionId for edit session or directToQueue for immediate addition.
        def create_queue_item(queue_id:, body:, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/category/queues/#{queue_id}/create/item",
            security: ["bearer"],
            body: body,
            version: "v3"
          )
        end

        # Create a comment or reply
        #
        # Create a top-level comment on a post (`isParentThread: true`, `parentId` = postId) or a reply to an existing comment (`isParentThread: false`, `parentId` = commentId). Per-platform content max length: Facebook 8000, Instagram 2200, Linkedin 3000, Community 8000, Tiktok 150, Bluesky 300, Youtube 10000, Threads 500.
        #
        # **Optional-field platform support:**
        # - `attachments` — supported on **Facebook only**. Ignored on Instagram, LinkedIn, TikTok, Bluesky, Community (Community processes the field but external URLs are not rendered due to its bucket restriction).
        # - `mentions` — supported on **Facebook**, **LinkedIn**, and **Community** only. Ignored on Instagram, TikTok, Bluesky.
        # - `notifyAllGroupMembers` — supported on **Community** only. When `true`, all group members get a push/in-app notification (equivalent to an `@everyone` broadcast). Independent of the `mentions` array and of `@everyone` text in `content`. Default `false`.
        def create_comment(platform:, body:, location_id: nil, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/comments/#{platform}",
            security: [],
            params: { "locationId" => location_id }.compact,
            body: body,
            version: "v3"
          )
        end

        # Like a comment
        #
        # Like a comment by its **Highlevel** comment ID (the `_id` returned by the list-comments endpoint — not the native platform ID).
        #
        # Works for any comment level — top-level comments, replies, and replies-to-replies. **Supported platforms:** Facebook, LinkedIn, Community, TikTok, Bluesky. Instagram is not supported (passing `instagram` returns 400).
        def create_like(platform:, id:, location_id: nil, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/comments/#{platform}/#{id}/like",
            security: [],
            params: { "locationId" => location_id }.compact,
            version: "v3"
          )
        end

        # Unlike a comment
        #
        # Remove a like from a comment by its **Highlevel** comment ID (the `_id` returned by the list-comments endpoint — not the native platform ID).
        #
        # Works for any comment level — top-level comments, replies, and replies-to-replies. **Supported platforms:** Facebook, LinkedIn, Community, TikTok, Bluesky. Instagram is not supported (passing `instagram` returns 400).
        def delete_like(platform:, id:, location_id: nil, **_opts)
          request(
            method: :delete,
            path: "/social-media-posting/comments/#{platform}/#{id}/like",
            security: [],
            params: { "locationId" => location_id }.compact,
            version: "v3"
          )
        end

        # List comments for a post or thread
        #
        # Paginated list of comments scoped to a post (`parentId` = postId) or a comment thread (`parentId` = commentId). Use `skip`/`limit` for pagination, `sortBy` for ordering, `originIds` to filter by connected account, and `search` for keyword search.
        def get_comment_list(platform:, body:, location_id: nil, **_opts)
          request(
            method: :post,
            path: "/social-media-posting/comments/#{platform}/list",
            security: [],
            params: { "locationId" => location_id }.compact,
            body: body,
            version: "v3"
          )
        end
      end
    end
  end
end
