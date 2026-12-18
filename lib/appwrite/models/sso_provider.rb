# frozen_string_literal: true

module Appwrite
    module Models
        class SsoProvider
            attr_reader :id
            attr_reader :created_at
            attr_reader :updated_at
            attr_reader :team_id
            attr_reader :type
            attr_reader :name
            attr_reader :roles
            attr_reader :enabled
            attr_reader :oidc_client_id
            attr_reader :oidc_client_secret_set
            attr_reader :oidc_well_known_url
            attr_reader :oidc_authorization_url
            attr_reader :oidc_token_url
            attr_reader :oidc_user_info_url

            def initialize(
                id:,
                created_at:,
                updated_at:,
                team_id:,
                type:,
                name:,
                roles:,
                enabled:,
                oidc_client_id:,
                oidc_client_secret_set:,
                oidc_well_known_url:,
                oidc_authorization_url:,
                oidc_token_url:,
                oidc_user_info_url:
            )
                @id = id
                @created_at = created_at
                @updated_at = updated_at
                @team_id = team_id
                @type = validate_type(type)
                @name = name
                @roles = roles
                @enabled = enabled
                @oidc_client_id = oidc_client_id
                @oidc_client_secret_set = oidc_client_secret_set
                @oidc_well_known_url = oidc_well_known_url
                @oidc_authorization_url = oidc_authorization_url
                @oidc_token_url = oidc_token_url
                @oidc_user_info_url = oidc_user_info_url
            end

            def self.from(map:)
                map = { "$id" => "", "$createdAt" => "", "$updatedAt" => "", "teamId" => "", "type" => "oidc", "name" => "", "roles" => [], "enabled" => false, "oidcClientId" => "", "oidcClientSecretSet" => false, "oidcWellKnownURL" => "", "oidcAuthorizationURL" => "", "oidcTokenURL" => "", "oidcUserInfoURL" => "" }.merge(map)
                SsoProvider.new(
                    id: map["$id"],
                    created_at: map["$createdAt"],
                    updated_at: map["$updatedAt"],
                    team_id: map["teamId"],
                    type: map["type"],
                    name: map["name"],
                    roles: map["roles"],
                    enabled: map["enabled"],
                    oidc_client_id: map["oidcClientId"],
                    oidc_client_secret_set: map["oidcClientSecretSet"],
                    oidc_well_known_url: map["oidcWellKnownURL"],
                    oidc_authorization_url: map["oidcAuthorizationURL"],
                    oidc_token_url: map["oidcTokenURL"],
                    oidc_user_info_url: map["oidcUserInfoURL"]
                )
            end

            def to_map
                {
                    "$id": @id,
                    "$createdAt": @created_at,
                    "$updatedAt": @updated_at,
                    "teamId": @team_id,
                    "type": @type,
                    "name": @name,
                    "roles": @roles,
                    "enabled": @enabled,
                    "oidcClientId": @oidc_client_id,
                    "oidcClientSecretSet": @oidc_client_secret_set,
                    "oidcWellKnownURL": @oidc_well_known_url,
                    "oidcAuthorizationURL": @oidc_authorization_url,
                    "oidcTokenURL": @oidc_token_url,
                    "oidcUserInfoURL": @oidc_user_info_url
                }
            end

            private

            def validate_type(type)
                valid_type = [
                    Appwrite::Enums::SsoProviderType::OIDC,
                ]

                unless valid_type.include?(type)
                    raise ArgumentError, "Invalid " + type + ". Must be one of: " + valid_type.join(', ')
                end

                type
            end
        end
    end
end
