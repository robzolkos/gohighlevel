# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/saas-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class Saas < HighLevel::Resources::Base
        # Get locations by stripeId with companyId
        #
        # Get locations by stripeCustomerId or stripeSubscriptionId with companyId
        def locations_deprecated(customer_id: nil, subscription_id: nil, company_id: nil, **_opts)
          request(
            method: :get,
            path: "/saas-api/public-api/locations",
            security: ["Agency-Access"],
            params: { "customerId" => customer_id, "subscriptionId" => subscription_id, "companyId" => company_id }.compact,
            version: "v3"
          )
        end

        # Update SaaS subscription
        #
        # Update SaaS subscription for given locationId and customerId
        def generate_payment_link_deprecated(location_id:, body:, **_opts)
          request(
            method: :put,
            path: "/saas-api/public-api/update-saas-subscription/#{location_id}",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Disable SaaS for locations
        #
        # Disable SaaS for locations for given locationIds
        def bulk_disable_saas_deprecated(company_id:, body:, **_opts)
          request(
            method: :post,
            path: "/saas-api/public-api/bulk-disable-saas/#{company_id}",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Enable SaaS for Sub-Account (Formerly Location)
        #
        # <div>
        #                   <p>Enable SaaS for Sub-Account (Formerly Location) based on the data provided</p>
        #                   <div>
        # <span>
        #                      :::info
        #  This feature is only available on Agency Pro ($497) plan.
        #  :::
        #  </span>
        #                   </div>
        #                 </div>
        #
        def enable_saas_location_deprecated(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/saas-api/public-api/enable-saas/#{location_id}",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Pause location
        #
        # Pause Sub account for given locationId
        def pause_location_deprecated(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/saas-api/public-api/pause/#{location_id}",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Update Rebilling
        #
        # Bulk update rebilling for given locationIds
        def update_rebilling_deprecated(company_id:, body:, **_opts)
          request(
            method: :post,
            path: "/saas-api/public-api/update-rebilling/#{company_id}",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Get Agency Plans
        #
        # Fetch all agency subscription plans for a given company ID
        def get_agency_plans_deprecated(company_id:, **_opts)
          request(
            method: :get,
            path: "/saas-api/public-api/agency-plans/#{company_id}",
            security: ["Agency-Access"],
            version: "v3"
          )
        end

        # Get Location Subscription Details
        #
        # Fetch subscription details for a specific location from location metadata
        def get_location_subscription_deprecated(location_id:, company_id: nil, **_opts)
          request(
            method: :get,
            path: "/saas-api/public-api/get-saas-subscription/#{location_id}",
            security: ["Agency-Access"],
            params: { "companyId" => company_id }.compact,
            version: "v3"
          )
        end

        # Bulk Enable SaaS
        #
        # Enable SaaS mode for multiple locations with support for both SaaS v1 and v2
        def bulk_enable_saas_deprecated(company_id:, body:, **_opts)
          request(
            method: :post,
            path: "/saas-api/public-api/bulk-enable-saas/#{company_id}",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Get SaaS Locations
        #
        # Fetch all SaaS-activated locations for a company with pagination
        def get_saas_locations_deprecated(company_id:, page: nil, **_opts)
          request(
            method: :get,
            path: "/saas-api/public-api/saas-locations/#{company_id}",
            security: ["Agency-Access"],
            params: { "page" => page }.compact,
            version: "v3"
          )
        end

        # Get SaaS Plan
        #
        # Fetch a specific SaaS plan by plan ID
        def get_saas_plan_deprecated(plan_id:, company_id: nil, **_opts)
          request(
            method: :get,
            path: "/saas-api/public-api/saas-plan/#{plan_id}",
            security: ["Agency-Access"],
            params: { "companyId" => company_id }.compact,
            version: "v3"
          )
        end

        # Get locations by stripeId with companyId
        #
        # Get locations by stripeCustomerId or stripeSubscriptionId with companyId
        def locations(customer_id: nil, subscription_id: nil, company_id: nil, **_opts)
          request(
            method: :get,
            path: "/saas/locations",
            security: ["Agency-Access"],
            params: { "customerId" => customer_id, "subscriptionId" => subscription_id, "companyId" => company_id }.compact,
            version: "v3"
          )
        end

        # Update SaaS subscription
        #
        # Update SaaS subscription for given locationId and customerId
        def generate_payment_link(location_id:, body:, **_opts)
          request(
            method: :put,
            path: "/saas/update-saas-subscription/#{location_id}",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Disable SaaS for locations
        #
        # Disable SaaS for locations for given locationIds
        def bulk_disable_saas(company_id:, body:, **_opts)
          request(
            method: :post,
            path: "/saas/bulk-disable-saas/#{company_id}",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Enable SaaS for Sub-Account (Formerly Location)
        #
        # <div>
        #                   <p>Enable SaaS for Sub-Account (Formerly Location) based on the data provided</p>
        #                   <div>
        # <span>
        #                      :::info
        #  This feature is only available on Agency Pro ($497) plan.
        #  :::
        #  </span>
        #                   </div>
        #                 </div>
        #
        def enable_saas_location(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/saas/enable-saas/#{location_id}",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Pause location
        #
        # Pause Sub account for given locationId
        def pause_location(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/saas/pause/#{location_id}",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Update Rebilling
        #
        # Bulk update rebilling for given locationIds
        def update_rebilling(company_id:, body:, **_opts)
          request(
            method: :post,
            path: "/saas/update-rebilling/#{company_id}",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Get Agency Plans
        #
        # Fetch all agency subscription plans for a given company ID
        def get_agency_plans(company_id:, **_opts)
          request(
            method: :get,
            path: "/saas/agency-plans/#{company_id}",
            security: ["Agency-Access"],
            version: "v3"
          )
        end

        # Get Location Subscription Details
        #
        # Fetch subscription details for a specific location from location metadata
        def get_location_subscription(location_id:, company_id: nil, **_opts)
          request(
            method: :get,
            path: "/saas/get-saas-subscription/#{location_id}",
            security: ["Agency-Access"],
            params: { "companyId" => company_id }.compact,
            version: "v3"
          )
        end

        # Bulk Enable SaaS
        #
        # Enable SaaS mode for multiple locations with support for both SaaS v1 and v2
        def bulk_enable_saas(company_id:, body:, **_opts)
          request(
            method: :post,
            path: "/saas/bulk-enable-saas/#{company_id}",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Get SaaS Locations
        #
        # Fetch all SaaS-activated locations for a company with pagination
        def get_saas_locations(company_id:, page: nil, **_opts)
          request(
            method: :get,
            path: "/saas/saas-locations/#{company_id}",
            security: ["Agency-Access"],
            params: { "page" => page }.compact,
            version: "v3"
          )
        end

        # Get SaaS Plan
        #
        # Fetch a specific SaaS plan by plan ID
        def get_saas_plan(plan_id:, company_id: nil, **_opts)
          request(
            method: :get,
            path: "/saas/saas-plan/#{plan_id}",
            security: ["Agency-Access"],
            params: { "companyId" => company_id }.compact,
            version: "v3"
          )
        end

        # Allow Attach Rebilling
        #
        # Marks a SaaS sub-account as awaiting rebilling attach and optionally stores the rebilling configuration that should be applied when the rebilling config is created. Sets payment_pending on the sub-account. Only allowed when the sub-account is in setup_pending state.
        def allow_attach_rebilling(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/saas/allow-attach-rebilling/#{location_id}",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end

        # Get Location Wallet Balance
        #
        # Fetch the wallet balance for a specific location. Returns a resource object with balance details.
        def get_location_wallet_balance(company_id:, location_id:, **_opts)
          request(
            method: :get,
            path: "/saas-api/public-api/companies/#{company_id}/locations/#{location_id}/wallet-balance",
            security: ["Agency-Access"],
            version: "v3"
          )
        end

        # Update Location Wallet Balance
        #
        # Update the wallet balance or complimentary credit settings for a specific location. Supports partial updates via updateMask field (AIP-134 compliant).
        def update_location_wallet_balance(company_id:, location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/saas-api/public-api/companies/#{company_id}/locations/#{location_id}/wallet-balance/complimentary-credits",
            security: ["Agency-Access"],
            body: body,
            version: "v3"
          )
        end
      end
    end
  end
end
