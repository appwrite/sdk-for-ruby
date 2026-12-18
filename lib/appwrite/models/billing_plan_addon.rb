# frozen_string_literal: true

module Appwrite
    module Models
        class BillingPlanAddon
            attr_reader :seats
            attr_reader :projects
            attr_reader :probes
            attr_reader :responders

            def initialize(
                seats: nil,
                projects: nil,
                probes: nil,
                responders: nil
            )
                @seats = seats
                @projects = projects
                @probes = probes
                @responders = responders
            end

            def self.from(map:)
                BillingPlanAddon.new(
                    seats: map["seats"].nil? ? nil : BillingPlanAddonDetails.from(map: map["seats"]),
                    projects: map["projects"].nil? ? nil : BillingPlanAddonDetails.from(map: map["projects"]),
                    probes: map["probes"].nil? ? nil : BillingPlanAddonDetails.from(map: map["probes"]),
                    responders: map["responders"].nil? ? nil : BillingPlanAddonDetails.from(map: map["responders"])
                )
            end

            def to_map
                {
                    "seats": @seats&.to_map,
                    "projects": @projects&.to_map,
                    "probes": @probes&.to_map,
                    "responders": @responders&.to_map
                }
            end
        end
    end
end
