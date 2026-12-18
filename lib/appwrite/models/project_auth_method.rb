# frozen_string_literal: true

module Appwrite
    module Models
        class ProjectAuthMethod
            attr_reader :id
            attr_reader :enabled

            def initialize(
                id:,
                enabled:
            )
                @id = validate_id(id)
                @enabled = enabled
            end

            def self.from(map:)
                map = { "enabled" => true }.merge(map)
                ProjectAuthMethod.new(
                    id: map["$id"],
                    enabled: map["enabled"]
                )
            end

            def to_map
                {
                    "$id": @id,
                    "enabled": @enabled
                }
            end

            private

            def validate_id(id)
                valid_id = [
                    Appwrite::Enums::ProjectAuthMethodId::EMAIL_PASSWORD,
                    Appwrite::Enums::ProjectAuthMethodId::MAGIC_URL,
                    Appwrite::Enums::ProjectAuthMethodId::EMAIL_OTP,
                    Appwrite::Enums::ProjectAuthMethodId::ANONYMOUS,
                    Appwrite::Enums::ProjectAuthMethodId::INVITES,
                    Appwrite::Enums::ProjectAuthMethodId::JWT,
                    Appwrite::Enums::ProjectAuthMethodId::PHONE,
                    Appwrite::Enums::ProjectAuthMethodId::PASSKEY,
                    Appwrite::Enums::ProjectAuthMethodId::QR,
                    Appwrite::Enums::ProjectAuthMethodId::LDAP,
                ]

                unless valid_id.include?(id)
                    raise ArgumentError, "Invalid " + id + ". Must be one of: " + valid_id.join(', ')
                end

                id
            end
        end
    end
end
