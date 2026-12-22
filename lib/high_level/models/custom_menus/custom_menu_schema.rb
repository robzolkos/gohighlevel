# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/custom-menus.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module CustomMenus
      CustomMenuSchema = Data.define(:id, :icon, :title, :url, :order, :show_on_company, :show_on_location, :show_to_all_locations, :locations, :open_mode, :user_role, :allow_camera, :allow_microphone)
    end
  end
end
