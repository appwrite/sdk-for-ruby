# frozen_string_literal: true

module Appwrite
    module Models
        class ProxyRuleRecordRegion
            attr_reader :id
            attr_reader :name
            attr_reader :status
            attr_reader :current

            def initialize(
                id:,
                name:,
                status:,
                current:
            )
                @id = id
                @name = name
                @status = status
                @current = current
            end

            def self.from(map:)
                map = { "id" => "", "name" => "", "status" => "", "current" => [] }.merge(map)
                ProxyRuleRecordRegion.new(
                    id: map["id"],
                    name: map["name"],
                    status: map["status"],
                    current: map["current"]
                )
            end

            def to_map
                {
                    "id": @id,
                    "name": @name,
                    "status": @status,
                    "current": @current
                }
            end
        end
    end
end
