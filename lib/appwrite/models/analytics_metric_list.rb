# frozen_string_literal: true

module Appwrite
    module Models
        class AnalyticsMetricList
            attr_reader :total
            attr_reader :metrics
            attr_reader :start_at
            attr_reader :end_at

            def initialize(
                total:,
                metrics:,
                start_at:,
                end_at:
            )
                @total = total
                @metrics = metrics
                @start_at = start_at
                @end_at = end_at
            end

            def self.from(map:)
                map = { "total" => 0, "metrics" => [], "startAt" => "", "endAt" => "" }.merge(map)
                AnalyticsMetricList.new(
                    total: map["total"],
                    metrics: map["metrics"].map { |it| AnalyticsMetric.from(map: it) },
                    start_at: map["startAt"],
                    end_at: map["endAt"]
                )
            end

            def to_map
                {
                    "total": @total,
                    "metrics": @metrics.map { |it| it.to_map },
                    "startAt": @start_at,
                    "endAt": @end_at
                }
            end
        end
    end
end
