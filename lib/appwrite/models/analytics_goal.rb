# frozen_string_literal: true

module Appwrite
    module Models
        class AnalyticsGoal
            attr_reader :id
            attr_reader :created_at
            attr_reader :updated_at
            attr_reader :property_id
            attr_reader :name
            attr_reader :type
            attr_reader :event_name
            attr_reader :page_path
            attr_reader :queries

            def initialize(
                id:,
                created_at:,
                updated_at:,
                property_id:,
                name:,
                type:,
                event_name:,
                page_path:,
                queries:
            )
                @id = id
                @created_at = created_at
                @updated_at = updated_at
                @property_id = property_id
                @name = name
                @type = validate_type(type)
                @event_name = event_name
                @page_path = page_path
                @queries = queries
            end

            def self.from(map:)
                map = { "$id" => "", "$createdAt" => "", "$updatedAt" => "", "propertyId" => "", "name" => "", "type" => "event", "eventName" => "", "pagePath" => "", "queries" => [] }.merge(map)
                AnalyticsGoal.new(
                    id: map["$id"],
                    created_at: map["$createdAt"],
                    updated_at: map["$updatedAt"],
                    property_id: map["propertyId"],
                    name: map["name"],
                    type: map["type"],
                    event_name: map["eventName"],
                    page_path: map["pagePath"],
                    queries: map["queries"]
                )
            end

            def to_map
                {
                    "$id": @id,
                    "$createdAt": @created_at,
                    "$updatedAt": @updated_at,
                    "propertyId": @property_id,
                    "name": @name,
                    "type": @type,
                    "eventName": @event_name,
                    "pagePath": @page_path,
                    "queries": @queries
                }
            end

            private

            def validate_type(type)
                valid_type = [
                    Appwrite::Enums::AnalyticsGoalType::EVENT,
                    Appwrite::Enums::AnalyticsGoalType::PAGE,
                ]

                unless valid_type.include?(type)
                    raise ArgumentError, "Invalid " + type + ". Must be one of: " + valid_type.join(', ')
                end

                type
            end
        end
    end
end
