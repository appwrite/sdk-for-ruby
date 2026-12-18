# frozen_string_literal: true

module Appwrite
    module Models
        class SandboxPortList
            attr_reader :total
            attr_reader :ports

            def initialize(
                total:,
                ports:
            )
                @total = total
                @ports = ports
            end

            def self.from(map:)
                map = { "total" => 0, "ports" => [] }.merge(map)
                SandboxPortList.new(
                    total: map["total"],
                    ports: map["ports"].map { |it| SandboxPort.from(map: it) }
                )
            end

            def to_map
                {
                    "total": @total,
                    "ports": @ports.map { |it| it.to_map }
                }
            end
        end
    end
end
