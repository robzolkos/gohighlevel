# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/businesses.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module Businesses
      BusinessDto = Data.define(:id, :name, :phone, :email, :website, :address, :city, :description, :state, :postal_code, :country, :updated_by, :location_id, :created_by, :created_at, :updated_at)
    end
  end
end
