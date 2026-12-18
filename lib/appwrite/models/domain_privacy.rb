# frozen_string_literal: true

module Appwrite
    module Models
        class DomainPrivacy
            attr_reader :enabled

            def initialize(
                enabled:
            )
                @enabled = enabled
            end

            def self.from(map:)
                map = { "enabled" => false }.merge(map)
                DomainPrivacy.new(
                    enabled: map["enabled"]
                )
            end

            def to_map
                {
                    "enabled": @enabled
                }
            end
        end
    end
end
