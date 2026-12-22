# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/users-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Users
        CreateUserDto = Data.define(:company_id, :email, :password, :phone, :type, :role, :location_ids, :permissions, :scopes, :scopes_assigned_to_only, :profile_photo, :twilio_phone, :platform_language, :first_name, :last_name)
      end
    end
  end
end
