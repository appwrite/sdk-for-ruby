# frozen_string_literal: true

module Appwrite
    module Models
        class Team
            attr_reader :id
            attr_reader :created_at
            attr_reader :updated_at
            attr_reader :name
            attr_reader :total
            attr_reader :prefs
            attr_reader :sso_required

            def initialize(
                id:,
                created_at:,
                updated_at:,
                name:,
                total:,
                prefs:,
                sso_required:
            )
                @id = id
                @created_at = created_at
                @updated_at = updated_at
                @name = name
                @total = total
                @prefs = prefs
                @sso_required = sso_required
            end

            def self.from(map:)
                map = { "$id" => "", "$createdAt" => "", "$updatedAt" => "", "name" => "", "total" => 0, "ssoRequired" => false }.merge(map)
                Team.new(
                    id: map["$id"],
                    created_at: map["$createdAt"],
                    updated_at: map["$updatedAt"],
                    name: map["name"],
                    total: map["total"],
                    prefs: Preferences.from(map: map["prefs"]),
                    sso_required: map["ssoRequired"]
                )
            end

            def to_map
                {
                    "$id": @id,
                    "$createdAt": @created_at,
                    "$updatedAt": @updated_at,
                    "name": @name,
                    "total": @total,
                    "prefs": @prefs.to_map,
                    "ssoRequired": @sso_required
                }
            end
        end
    end
end
