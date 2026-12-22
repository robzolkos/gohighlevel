# frozen_string_literal: true

module HighLevel
  module Middleware
    # Faraday middleware. On a 401 (raised by ErrorHandler as
    # UnauthorizedError), asks TokenRefresher for a new access token,
    # rewrites the Authorization header, and retries the request once.
    # The retry is marked via env.request.context so a second 401 cannot
    # loop.
    class RefreshOn401 < Faraday::Middleware
      # Request-options context key marking that a refresh+retry has
      # already been attempted, so a second 401 cannot loop.
      RETRY_FLAG = :high_level_refresh_attempted

      # @param app [#call] the next middleware in the stack
      # @param refresher [HighLevel::TokenRefresher] resolves a fresh token
      # @param resolver [HighLevel::TokenResolver] extracts the resource id
      #   from the failed request
      def initialize(app, refresher:, resolver:)
        super(app)
        @refresher = refresher
        @resolver = resolver
      end

      # Invokes the downstream stack; on a 401 attempts one refresh+retry.
      def call(env)
        # Encoding replaces env.body, but both the resource lookup and the
        # retry need the body as the caller passed it.
        body = env.body
        @app.call(env)
      rescue HighLevel::UnauthorizedError => e
        raise e if already_retried?(env)

        env.body = body
        new_token = refresh_token_for(env)
        raise e if new_token.nil?

        retry_with(new_token, env)
      end

      private

      def refresh_token_for(env)
        resource_id = resolve_resource_id(env)
        @refresher.refresh_for(resource_id: resource_id) if resource_id
      end

      def retry_with(token, env)
        mark_retried(env)
        rewind_files(env.body)
        env.request_headers["Authorization"] = "Bearer #{token}"
        @app.call(env)
      end

      def rewind_files(body)
        return unless body.is_a?(Hash)

        body.each_value { |value| value.rewind if value.respond_to?(:rewind) }
      end

      def already_retried?(env)
        ctx = env.request&.context
        ctx.is_a?(Hash) && ctx[RETRY_FLAG] == true
      end

      def mark_retried(env)
        env.request ||= Faraday::RequestOptions.new
        env.request.context ||= {}
        env.request.context[RETRY_FLAG] = true
      end

      def resolve_resource_id(env)
        ctx = env.request&.context
        security = ctx.is_a?(Hash) ? ctx[Authentication::CONTEXT_KEY] : nil

        @resolver.extract_resource_id(
          security_requirements: security&.dig(:security_requirements) || [],
          headers: env.request_headers,
          query: parse_query(env.url&.query),
          body: env.body,
          preference: security&.dig(:preference)
        )
      end

      def parse_query(query_string)
        return {} if query_string.nil? || query_string.empty?

        URI.decode_www_form(query_string).to_h
      end
    end
  end
end
