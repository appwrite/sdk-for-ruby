# frozen_string_literal: true

module Appwrite
    module Models
        class Sandbox
            attr_reader :id
            attr_reader :created_at
            attr_reader :updated_at
            attr_reader :image
            attr_reader :specification
            attr_reader :status
            attr_reader :url
            attr_reader :timeout
            attr_reader :idle_timeout
            attr_reader :stopped_at
            attr_reader :storage

            def initialize(
                id:,
                created_at:,
                updated_at:,
                image:,
                specification:,
                status:,
                url:,
                timeout:,
                idle_timeout:,
                stopped_at: nil,
                storage:
            )
                @id = id
                @created_at = created_at
                @updated_at = updated_at
                @image = image
                @specification = specification
                @status = status
                @url = url
                @timeout = timeout
                @idle_timeout = idle_timeout
                @stopped_at = stopped_at
                @storage = storage
            end

            def self.from(map:)
                map = { "$id" => "", "$createdAt" => "", "$updatedAt" => "", "image" => "", "specification" => "", "status" => "", "url" => "", "timeout" => 0, "idleTimeout" => 0, "storage" => 0 }.merge(map)
                Sandbox.new(
                    id: map["$id"],
                    created_at: map["$createdAt"],
                    updated_at: map["$updatedAt"],
                    image: map["image"],
                    specification: map["specification"],
                    status: map["status"],
                    url: map["url"],
                    timeout: map["timeout"],
                    idle_timeout: map["idleTimeout"],
                    stopped_at: map["stoppedAt"],
                    storage: map["storage"]
                )
            end

            def to_map
                {
                    "$id": @id,
                    "$createdAt": @created_at,
                    "$updatedAt": @updated_at,
                    "image": @image,
                    "specification": @specification,
                    "status": @status,
                    "url": @url,
                    "timeout": @timeout,
                    "idleTimeout": @idle_timeout,
                    "stoppedAt": @stopped_at,
                    "storage": @storage
                }
            end
        end
    end
end
