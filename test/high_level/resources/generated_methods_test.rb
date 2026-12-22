# frozen_string_literal: true

require "test_helper"

module HighLevel
  module Resources
    # Calls every generated method with only its required arguments, so a
    # method that can't build its request fails here rather than in
    # someone's app.
    class GeneratedMethodsTest < Minitest::Test
      def setup
        @client = Client.new(private_integration_token: "pit-xyz")
        stub_request(:any, /.*/).to_return do |request|
          @last = request
          { status: 200, body: "{}", headers: { "Content-Type" => "application/json" } }
        end
      end

      def test_every_method_sends_a_request
        failures = each_method.filter_map { |resource, name| failure_for(resource.method(name)) }

        assert_empty failures
      end

      def test_undeclared_path_parameters_are_required_arguments
        @client.users.update_user(user_id: "user-1", body: { firstName: "Ada" })

        assert_requested :put, "https://services.leadconnectorhq.com/users/user-1"
        assert_raises(ArgumentError) { @client.users.update_user(body: {}) }
      end

      private

      def each_method
        RESOURCE_REGISTRY.keys.flat_map do |app|
          resource = @client.public_send(app)
          resource.class.public_instance_methods(false).map { |name| [resource, name] }
        end
      end

      def failure_for(method)
        @last = nil
        method.call(**required_arguments(method))
        label = "#{method.owner}##{method.name}"
        return "#{label} sent no request" unless @last

        "#{label} built #{@last.uri.path}" if @last.uri.path.match?(%r{//|[{}]})
      rescue NameError, ArgumentError => e
        "#{method.owner}##{method.name}: #{e.message}"
      end

      def required_arguments(method)
        method.parameters.filter_map { |type, name| name if type == :keyreq }
              .to_h { |name| [name, name == :body ? { "a" => "b" } : "x1"] }
      end
    end
  end
end
