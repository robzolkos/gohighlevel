# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/contacts-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Contacts
        UpsertContactDtoV3 = Data.define(:first_name, :last_name, :name, :email, :location_id, :gender, :phone, :address1, :city, :state, :postal_code, :website, :timezone, :dnd, :inbound_dnd_settings, :tags, :custom_fields, :source, :date_of_birth, :country, :company_name, :assigned_to, :create_new_if_duplicate_allowed, :dnd_settings)
      end
    end
  end
end
