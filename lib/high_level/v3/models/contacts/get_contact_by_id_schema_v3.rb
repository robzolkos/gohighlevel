# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/contacts-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Contacts
        GetContactByIdSchemaV3 = Data.define(:id, :name, :location_id, :first_name, :last_name, :email, :email_lower_case, :timezone, :company_name, :phone, :dnd, :type, :source, :assigned_to, :address1, :city, :state, :country, :postal_code, :website, :tags, :date_of_birth, :date_added, :date_updated, :attachments, :ssn, :keyword, :first_name_lower_case, :full_name_lower_case, :last_name_lower_case, :last_activity, :custom_fields, :business_id, :attribution_source, :last_attribution_source, :visitor_id, :dnd_settings)
      end
    end
  end
end
