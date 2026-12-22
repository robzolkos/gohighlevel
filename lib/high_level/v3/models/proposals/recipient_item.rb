# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/proposals-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Proposals
        RecipientItem = Data.define(:id, :first_name, :last_name, :email, :phone_number, :phone, :has_completed, :role, :is_primary, :signing_order, :img_url, :ip, :user_agent, :signed_date, :contact_name, :country, :entity_name, :initials_img_url, :last_viewed_at, :share_link)
      end
    end
  end
end
