# frozen_string_literal: true

module Appwrite
    module Models
        class UsageBillingPlan
            attr_reader :bandwidth
            attr_reader :executions
            attr_reader :member
            attr_reader :realtime
            attr_reader :realtime_messages
            attr_reader :realtime_bandwidth
            attr_reader :storage
            attr_reader :users
            attr_reader :gb_hours
            attr_reader :image_transformations
            attr_reader :credits
            attr_reader :analytics_events
            attr_reader :review_credits
            attr_reader :screenshots_generated
            attr_reader :databases_writes
            attr_reader :databases_reads
            attr_reader :embeddings_nomic_tokens
            attr_reader :embeddings_minilm_tokens
            attr_reader :dedicated_db_storage
            attr_reader :dedicated_db_bandwidth
            attr_reader :dedicated_db_replica
            attr_reader :dedicated_db_cross_region_replica
            attr_reader :dedicated_db_pitr
            attr_reader :dedicated_db_extensions

            def initialize(
                bandwidth: nil,
                executions: nil,
                member: nil,
                realtime: nil,
                realtime_messages: nil,
                realtime_bandwidth: nil,
                storage: nil,
                users: nil,
                gb_hours: nil,
                image_transformations: nil,
                credits: nil,
                analytics_events: nil,
                review_credits: nil,
                screenshots_generated: nil,
                databases_writes: nil,
                databases_reads: nil,
                embeddings_nomic_tokens: nil,
                embeddings_minilm_tokens: nil,
                dedicated_db_storage: nil,
                dedicated_db_bandwidth: nil,
                dedicated_db_replica: nil,
                dedicated_db_cross_region_replica: nil,
                dedicated_db_pitr: nil,
                dedicated_db_extensions: nil
            )
                @bandwidth = bandwidth
                @executions = executions
                @member = member
                @realtime = realtime
                @realtime_messages = realtime_messages
                @realtime_bandwidth = realtime_bandwidth
                @storage = storage
                @users = users
                @gb_hours = gb_hours
                @image_transformations = image_transformations
                @credits = credits
                @analytics_events = analytics_events
                @review_credits = review_credits
                @screenshots_generated = screenshots_generated
                @databases_writes = databases_writes
                @databases_reads = databases_reads
                @embeddings_nomic_tokens = embeddings_nomic_tokens
                @embeddings_minilm_tokens = embeddings_minilm_tokens
                @dedicated_db_storage = dedicated_db_storage
                @dedicated_db_bandwidth = dedicated_db_bandwidth
                @dedicated_db_replica = dedicated_db_replica
                @dedicated_db_cross_region_replica = dedicated_db_cross_region_replica
                @dedicated_db_pitr = dedicated_db_pitr
                @dedicated_db_extensions = dedicated_db_extensions
            end

            def self.from(map:)
                UsageBillingPlan.new(
                    bandwidth: map["bandwidth"].nil? ? nil : AdditionalResource.from(map: map["bandwidth"]),
                    executions: map["executions"].nil? ? nil : AdditionalResource.from(map: map["executions"]),
                    member: map["member"].nil? ? nil : AdditionalResource.from(map: map["member"]),
                    realtime: map["realtime"].nil? ? nil : AdditionalResource.from(map: map["realtime"]),
                    realtime_messages: map["realtimeMessages"].nil? ? nil : AdditionalResource.from(map: map["realtimeMessages"]),
                    realtime_bandwidth: map["realtimeBandwidth"].nil? ? nil : AdditionalResource.from(map: map["realtimeBandwidth"]),
                    storage: map["storage"].nil? ? nil : AdditionalResource.from(map: map["storage"]),
                    users: map["users"].nil? ? nil : AdditionalResource.from(map: map["users"]),
                    gb_hours: map["GBHours"].nil? ? nil : AdditionalResource.from(map: map["GBHours"]),
                    image_transformations: map["imageTransformations"].nil? ? nil : AdditionalResource.from(map: map["imageTransformations"]),
                    credits: map["credits"].nil? ? nil : AdditionalResource.from(map: map["credits"]),
                    analytics_events: map["analyticsEvents"].nil? ? nil : AdditionalResource.from(map: map["analyticsEvents"]),
                    review_credits: map["reviewCredits"].nil? ? nil : AdditionalResource.from(map: map["reviewCredits"]),
                    screenshots_generated: map["screenshotsGenerated"].nil? ? nil : AdditionalResource.from(map: map["screenshotsGenerated"]),
                    databases_writes: map["databasesWrites"].nil? ? nil : AdditionalResource.from(map: map["databasesWrites"]),
                    databases_reads: map["databasesReads"].nil? ? nil : AdditionalResource.from(map: map["databasesReads"]),
                    embeddings_nomic_tokens: map["embeddingsNomicTokens"].nil? ? nil : AdditionalResource.from(map: map["embeddingsNomicTokens"]),
                    embeddings_minilm_tokens: map["embeddingsMinilmTokens"].nil? ? nil : AdditionalResource.from(map: map["embeddingsMinilmTokens"]),
                    dedicated_db_storage: map["dedicatedDbStorage"].nil? ? nil : AdditionalResource.from(map: map["dedicatedDbStorage"]),
                    dedicated_db_bandwidth: map["dedicatedDbBandwidth"].nil? ? nil : AdditionalResource.from(map: map["dedicatedDbBandwidth"]),
                    dedicated_db_replica: map["dedicatedDbReplica"].nil? ? nil : AdditionalResource.from(map: map["dedicatedDbReplica"]),
                    dedicated_db_cross_region_replica: map["dedicatedDbCrossRegionReplica"].nil? ? nil : AdditionalResource.from(map: map["dedicatedDbCrossRegionReplica"]),
                    dedicated_db_pitr: map["dedicatedDbPitr"].nil? ? nil : AdditionalResource.from(map: map["dedicatedDbPitr"]),
                    dedicated_db_extensions: map["dedicatedDbExtensions"].nil? ? nil : AdditionalResource.from(map: map["dedicatedDbExtensions"])
                )
            end

            def to_map
                {
                    "bandwidth": @bandwidth&.to_map,
                    "executions": @executions&.to_map,
                    "member": @member&.to_map,
                    "realtime": @realtime&.to_map,
                    "realtimeMessages": @realtime_messages&.to_map,
                    "realtimeBandwidth": @realtime_bandwidth&.to_map,
                    "storage": @storage&.to_map,
                    "users": @users&.to_map,
                    "GBHours": @gb_hours&.to_map,
                    "imageTransformations": @image_transformations&.to_map,
                    "credits": @credits&.to_map,
                    "analyticsEvents": @analytics_events&.to_map,
                    "reviewCredits": @review_credits&.to_map,
                    "screenshotsGenerated": @screenshots_generated&.to_map,
                    "databasesWrites": @databases_writes&.to_map,
                    "databasesReads": @databases_reads&.to_map,
                    "embeddingsNomicTokens": @embeddings_nomic_tokens&.to_map,
                    "embeddingsMinilmTokens": @embeddings_minilm_tokens&.to_map,
                    "dedicatedDbStorage": @dedicated_db_storage&.to_map,
                    "dedicatedDbBandwidth": @dedicated_db_bandwidth&.to_map,
                    "dedicatedDbReplica": @dedicated_db_replica&.to_map,
                    "dedicatedDbCrossRegionReplica": @dedicated_db_cross_region_replica&.to_map,
                    "dedicatedDbPitr": @dedicated_db_pitr&.to_map,
                    "dedicatedDbExtensions": @dedicated_db_extensions&.to_map
                }
            end
        end
    end
end
