# frozen_string_literal: true

module HighLevel
  # Exposes every entry in a resource registry as a memoized accessor, so
  # +client.contacts+ returns a +Resources::Contacts+. Including classes
  # implement +resource_registry+ and +build_resource+.
  module ResourceAccessors
    # @return [Boolean] whether +name+ is a registered resource accessor
    def respond_to_missing?(name, include_private = false)
      resource_registry.key?(name) || super
    end

    # Resolves +client.<app>+ to a memoized resource instance.
    def method_missing(name, *args, **kwargs, &block)
      klass = resource_registry[name]
      return super unless klass && args.empty? && kwargs.empty? && block.nil?

      @resources ||= {}
      @resources[name] ||= build_resource(klass)
    end
  end
end
