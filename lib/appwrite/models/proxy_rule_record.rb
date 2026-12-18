# frozen_string_literal: true

module Appwrite
    module Models
        class ProxyRuleRecord
            attr_reader :id
            attr_reader :created_at
            attr_reader :updated_at
            attr_reader :type
            attr_reader :name
            attr_reader :expected
            attr_reader :current
            attr_reader :regions
            attr_reader :status
            attr_reader :message
            attr_reader :required

            def initialize(
                id:,
                created_at:,
                updated_at:,
                type:,
                name:,
                expected:,
                current:,
                regions: nil,
                status:,
                message:,
                required:
            )
                @id = id
                @created_at = created_at
                @updated_at = updated_at
                @type = type
                @name = name
                @expected = expected
                @current = current
                @regions = regions
                @status = status
                @message = message
                @required = required
            end

            def self.from(map:)
                map = { "$id" => "", "$createdAt" => "", "$updatedAt" => "", "type" => "", "name" => "", "expected" => "", "current" => [], "status" => "", "message" => "", "required" => false }.merge(map)
                ProxyRuleRecord.new(
                    id: map["$id"],
                    created_at: map["$createdAt"],
                    updated_at: map["$updatedAt"],
                    type: map["type"],
                    name: map["name"],
                    expected: map["expected"],
                    current: map["current"],
                    regions: map["regions"]&.map { |it| ProxyRuleRecordRegion.from(map: it) },
                    status: map["status"],
                    message: map["message"],
                    required: map["required"]
                )
            end

            def to_map
                {
                    "$id": @id,
                    "$createdAt": @created_at,
                    "$updatedAt": @updated_at,
                    "type": @type,
                    "name": @name,
                    "expected": @expected,
                    "current": @current,
                    "regions": @regions&.map { |it| it.to_map },
                    "status": @status,
                    "message": @message,
                    "required": @required
                }
            end
        end
    end
end
