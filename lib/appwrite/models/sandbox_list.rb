# frozen_string_literal: true

module Appwrite
    module Models
        class SandboxList
            attr_reader :total
            attr_reader :sandboxes

            def initialize(
                total:,
                sandboxes:
            )
                @total = total
                @sandboxes = sandboxes
            end

            def self.from(map:)
                map = { "total" => 0, "sandboxes" => [] }.merge(map)
                SandboxList.new(
                    total: map["total"],
                    sandboxes: map["sandboxes"].map { |it| Sandbox.from(map: it) }
                )
            end

            def to_map
                {
                    "total": @total,
                    "sandboxes": @sandboxes.map { |it| it.to_map }
                }
            end
        end
    end
end
