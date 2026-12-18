# frozen_string_literal: true

module Appwrite
    module Models
        class FunctionFramework
            attr_reader :key
            attr_reader :name
            attr_reader :runtimes
            attr_reader :entrypoint
            attr_reader :install_command

            def initialize(
                key:,
                name:,
                runtimes:,
                entrypoint:,
                install_command:
            )
                @key = key
                @name = name
                @runtimes = runtimes
                @entrypoint = entrypoint
                @install_command = install_command
            end

            def self.from(map:)
                map = { "key" => "", "name" => "", "runtimes" => [], "entrypoint" => "", "installCommand" => "" }.merge(map)
                FunctionFramework.new(
                    key: map["key"],
                    name: map["name"],
                    runtimes: map["runtimes"],
                    entrypoint: map["entrypoint"],
                    install_command: map["installCommand"]
                )
            end

            def to_map
                {
                    "key": @key,
                    "name": @name,
                    "runtimes": @runtimes,
                    "entrypoint": @entrypoint,
                    "installCommand": @install_command
                }
            end
        end
    end
end
