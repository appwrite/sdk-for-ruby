# frozen_string_literal: true

module Appwrite
    module Models
        class UsageApp
            attr_reader :range
            attr_reader :installations_total
            attr_reader :users_total
            attr_reader :installations
            attr_reader :users

            def initialize(
                range:,
                installations_total:,
                users_total:,
                installations:,
                users:
            )
                @range = range
                @installations_total = installations_total
                @users_total = users_total
                @installations = installations
                @users = users
            end

            def self.from(map:)
                map = { "range" => "", "installationsTotal" => 0, "usersTotal" => 0, "installations" => [], "users" => [] }.merge(map)
                UsageApp.new(
                    range: map["range"],
                    installations_total: map["installationsTotal"],
                    users_total: map["usersTotal"],
                    installations: map["installations"].map { |it| Metric.from(map: it) },
                    users: map["users"].map { |it| Metric.from(map: it) }
                )
            end

            def to_map
                {
                    "range": @range,
                    "installationsTotal": @installations_total,
                    "usersTotal": @users_total,
                    "installations": @installations.map { |it| it.to_map },
                    "users": @users.map { |it| it.to_map }
                }
            end
        end
    end
end
