# frozen_string_literal: true

module Appwrite
    module Models
        class SandboxFile
            attr_reader :name
            attr_reader :type
            attr_reader :size

            def initialize(
                name:,
                type:,
                size:
            )
                @name = name
                @type = type
                @size = size
            end

            def self.from(map:)
                map = { "name" => "", "type" => "file", "size" => 0 }.merge(map)
                SandboxFile.new(
                    name: map["name"],
                    type: map["type"],
                    size: map["size"]
                )
            end

            def to_map
                {
                    "name": @name,
                    "type": @type,
                    "size": @size
                }
            end
        end
    end
end
