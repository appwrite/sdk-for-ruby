# frozen_string_literal: true

module Appwrite
    module Models
        class PolicyAiData
            attr_reader :id
            attr_reader :retention
            attr_reader :regions
            attr_reader :training

            def initialize(
                id:,
                retention:,
                regions:,
                training:
            )
                @id = id
                @retention = retention
                @regions = validate_regions(regions)
                @training = training
            end

            def self.from(map:)
                map = { "$id" => "", "retention" => true, "regions" => [], "training" => true }.merge(map)
                PolicyAiData.new(
                    id: map["$id"],
                    retention: map["retention"],
                    regions: map["regions"],
                    training: map["training"]
                )
            end

            def to_map
                {
                    "$id": @id,
                    "retention": @retention,
                    "regions": @regions,
                    "training": @training
                }
            end

            private

            def validate_regions(regions)
                valid_regions = [
                    Appwrite::Enums::AIRegion::EU,
                    Appwrite::Enums::AIRegion::US,
                    Appwrite::Enums::AIRegion::UK,
                    Appwrite::Enums::AIRegion::CA,
                    Appwrite::Enums::AIRegion::AU,
                    Appwrite::Enums::AIRegion::JP,
                    Appwrite::Enums::AIRegion::SG,
                    Appwrite::Enums::AIRegion::IN,
                ]

                (regions || []).each do |value|
                    unless valid_regions.include?(value)
                        raise ArgumentError, "Invalid " + value.to_s + ". Must be one of: " + valid_regions.join(', ')
                    end
                end

                regions
            end
        end
    end
end
