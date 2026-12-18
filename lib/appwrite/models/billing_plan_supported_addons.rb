# frozen_string_literal: true

module Appwrite
    module Models
        class BillingPlanSupportedAddons
            attr_reader :baa
            attr_reader :premium_geo_db
            attr_reader :premium_geo_db_org
            attr_reader :sso
            attr_reader :sso_org
            attr_reader :backup_recovery
            attr_reader :ldap

            def initialize(
                baa:,
                premium_geo_db:,
                premium_geo_db_org:,
                sso:,
                sso_org:,
                backup_recovery:,
                ldap:
            )
                @baa = baa
                @premium_geo_db = premium_geo_db
                @premium_geo_db_org = premium_geo_db_org
                @sso = sso
                @sso_org = sso_org
                @backup_recovery = backup_recovery
                @ldap = ldap
            end

            def self.from(map:)
                map = { "baa" => false, "premiumGeoDB" => false, "premiumGeoDBOrg" => false, "sso" => false, "ssoOrg" => false, "backup_recovery" => false, "ldap" => false }.merge(map)
                BillingPlanSupportedAddons.new(
                    baa: map["baa"],
                    premium_geo_db: map["premiumGeoDB"],
                    premium_geo_db_org: map["premiumGeoDBOrg"],
                    sso: map["sso"],
                    sso_org: map["ssoOrg"],
                    backup_recovery: map["backup_recovery"],
                    ldap: map["ldap"]
                )
            end

            def to_map
                {
                    "baa": @baa,
                    "premiumGeoDB": @premium_geo_db,
                    "premiumGeoDBOrg": @premium_geo_db_org,
                    "sso": @sso,
                    "ssoOrg": @sso_org,
                    "backup_recovery": @backup_recovery,
                    "ldap": @ldap
                }
            end
        end
    end
end
