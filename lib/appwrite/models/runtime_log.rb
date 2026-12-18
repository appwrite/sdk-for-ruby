# frozen_string_literal: true

module Appwrite
    module Models
        class RuntimeLog
            attr_reader :id
            attr_reader :resource_type
            attr_reader :resource_id
            attr_reader :resource_internal_id
            attr_reader :deployment_id
            attr_reader :region
            attr_reader :timestamp
            attr_reader :stream
            attr_reader :message

            def initialize(
                id:,
                resource_type:,
                resource_id:,
                resource_internal_id:,
                deployment_id:,
                region:,
                timestamp:,
                stream:,
                message:
            )
                @id = id
                @resource_type = resource_type
                @resource_id = resource_id
                @resource_internal_id = resource_internal_id
                @deployment_id = deployment_id
                @region = region
                @timestamp = timestamp
                @stream = stream
                @message = message
            end

            def self.from(map:)
                map = { "$id" => "", "resourceType" => "", "resourceId" => "", "resourceInternalId" => "", "deploymentId" => "", "region" => "", "timestamp" => "", "stream" => "", "message" => "" }.merge(map)
                RuntimeLog.new(
                    id: map["$id"],
                    resource_type: map["resourceType"],
                    resource_id: map["resourceId"],
                    resource_internal_id: map["resourceInternalId"],
                    deployment_id: map["deploymentId"],
                    region: map["region"],
                    timestamp: map["timestamp"],
                    stream: map["stream"],
                    message: map["message"]
                )
            end

            def to_map
                {
                    "$id": @id,
                    "resourceType": @resource_type,
                    "resourceId": @resource_id,
                    "resourceInternalId": @resource_internal_id,
                    "deploymentId": @deployment_id,
                    "region": @region,
                    "timestamp": @timestamp,
                    "stream": @stream,
                    "message": @message
                }
            end
        end
    end
end
