# frozen_string_literal: true

module Appwrite
    module Models
        class DedicatedDatabasePooler
            attr_reader :enabled
            attr_reader :mode
            attr_reader :max_connections
            attr_reader :default_pool_size
            attr_reader :port
            attr_reader :read_write_splitting

            def initialize(
                enabled:,
                mode:,
                max_connections:,
                default_pool_size:,
                port:,
                read_write_splitting:
            )
                @enabled = enabled
                @mode = mode
                @max_connections = max_connections
                @default_pool_size = default_pool_size
                @port = port
                @read_write_splitting = read_write_splitting
            end

            def self.from(map:)
                map = { "enabled" => false, "mode" => "transaction", "maxConnections" => 100, "defaultPoolSize" => 20, "port" => 6432, "readWriteSplitting" => false }.merge(map)
                DedicatedDatabasePooler.new(
                    enabled: map["enabled"],
                    mode: map["mode"],
                    max_connections: map["maxConnections"],
                    default_pool_size: map["defaultPoolSize"],
                    port: map["port"],
                    read_write_splitting: map["readWriteSplitting"]
                )
            end

            def to_map
                {
                    "enabled": @enabled,
                    "mode": @mode,
                    "maxConnections": @max_connections,
                    "defaultPoolSize": @default_pool_size,
                    "port": @port,
                    "readWriteSplitting": @read_write_splitting
                }
            end
        end
    end
end
