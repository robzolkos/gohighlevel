# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/contacts-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Contacts
        GetNoteSchema = Data.define(:id, :body, :user_id, :date_added, :contact_id, :title, :color, :pinned)
      end
    end
  end
end
