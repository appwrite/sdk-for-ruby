# frozen_string_literal: true

module Appwrite
    module Models
        class Metric
            attr_reader :value
            attr_reader :date

            def initialize(
                value:,
                date:
            )
                @value = value
                @date = date
            end

            def self.from(map:)
                map = { "value" => -1, "date" => "" }.merge(map)
                Metric.new(
                    value: map["value"],
                    date: map["date"]
                )
            end

            def to_map
                {
                    "value": @value,
                    "date": @date
                }
            end
        end
    end
end
