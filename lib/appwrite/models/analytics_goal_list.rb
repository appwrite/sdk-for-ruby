# frozen_string_literal: true

module Appwrite
    module Models
        class AnalyticsGoalList
            attr_reader :total
            attr_reader :goals

            def initialize(
                total:,
                goals:
            )
                @total = total
                @goals = goals
            end

            def self.from(map:)
                map = { "total" => 0, "goals" => [] }.merge(map)
                AnalyticsGoalList.new(
                    total: map["total"],
                    goals: map["goals"].map { |it| AnalyticsGoal.from(map: it) }
                )
            end

            def to_map
                {
                    "total": @total,
                    "goals": @goals.map { |it| it.to_map }
                }
            end
        end
    end
end
