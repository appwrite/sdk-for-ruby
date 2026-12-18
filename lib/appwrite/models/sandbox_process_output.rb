# frozen_string_literal: true

module Appwrite
    module Models
        class SandboxProcessOutput
            attr_reader :data
            attr_reader :offset
            attr_reader :next_offset
            attr_reader :running
            attr_reader :exit_code

            def initialize(
                data:,
                offset:,
                next_offset:,
                running:,
                exit_code: nil
            )
                @data = data
                @offset = offset
                @next_offset = next_offset
                @running = running
                @exit_code = exit_code
            end

            def self.from(map:)
                map = { "data" => "", "offset" => 0, "nextOffset" => 0, "running" => false }.merge(map)
                SandboxProcessOutput.new(
                    data: map["data"],
                    offset: map["offset"],
                    next_offset: map["nextOffset"],
                    running: map["running"],
                    exit_code: map["exitCode"]
                )
            end

            def to_map
                {
                    "data": @data,
                    "offset": @offset,
                    "nextOffset": @next_offset,
                    "running": @running,
                    "exitCode": @exit_code
                }
            end
        end
    end
end
