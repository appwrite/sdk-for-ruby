# frozen_string_literal: true

module Appwrite
    module Models
        class SsoProviderList
            attr_reader :total
            attr_reader :providers

            def initialize(
                total:,
                providers:
            )
                @total = total
                @providers = providers
            end

            def self.from(map:)
                map = { "total" => 0, "providers" => [] }.merge(map)
                SsoProviderList.new(
                    total: map["total"],
                    providers: map["providers"].map { |it| SsoProvider.from(map: it) }
                )
            end

            def to_map
                {
                    "total": @total,
                    "providers": @providers.map { |it| it.to_map }
                }
            end
        end
    end
end
