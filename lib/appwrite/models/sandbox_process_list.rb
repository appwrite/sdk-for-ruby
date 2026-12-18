# frozen_string_literal: true

module Appwrite
    module Models
        class SandboxProcessList
            attr_reader :total
            attr_reader :processes

            def initialize(
                total:,
                processes:
            )
                @total = total
                @processes = processes
            end

            def self.from(map:)
                map = { "total" => 0, "processes" => [] }.merge(map)
                SandboxProcessList.new(
                    total: map["total"],
                    processes: map["processes"].map { |it| SandboxProcess.from(map: it) }
                )
            end

            def to_map
                {
                    "total": @total,
                    "processes": @processes.map { |it| it.to_map }
                }
            end
        end
    end
end
