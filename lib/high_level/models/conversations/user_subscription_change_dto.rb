# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/conversations.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module Conversations
      UserSubscriptionChangeDto = Data.define(:location_id, :contact_id, :email, :subscription_action, :legal_reason, :legal_description)
    end
  end
end
