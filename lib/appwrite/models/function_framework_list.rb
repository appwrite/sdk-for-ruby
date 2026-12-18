# frozen_string_literal: true

module Appwrite
    module Models
        class FunctionFrameworkList
            attr_reader :total
            attr_reader :frameworks

            def initialize(
                total:,
                frameworks:
            )
                @total = total
                @frameworks = frameworks
            end

            def self.from(map:)
                map = { "total" => 0, "frameworks" => [] }.merge(map)
                FunctionFrameworkList.new(
                    total: map["total"],
                    frameworks: map["frameworks"].map { |it| FunctionFramework.from(map: it) }
                )
            end

            def to_map
                {
                    "total": @total,
                    "frameworks": @frameworks.map { |it| it.to_map }
                }
            end
        end
    end
end
