# frozen_string_literal: true

module Appwrite
    module Models
        class SandboxPort
            attr_reader :port
            attr_reader :listening
            attr_reader :exposed
            attr_reader :url

            def initialize(
                port:,
                listening:,
                exposed:,
                url:
            )
                @port = port
                @listening = listening
                @exposed = exposed
                @url = url
            end

            def self.from(map:)
                map = { "port" => 0, "listening" => false, "exposed" => false, "url" => "" }.merge(map)
                SandboxPort.new(
                    port: map["port"],
                    listening: map["listening"],
                    exposed: map["exposed"],
                    url: map["url"]
                )
            end

            def to_map
                {
                    "port": @port,
                    "listening": @listening,
                    "exposed": @exposed,
                    "url": @url
                }
            end
        end
    end
end
