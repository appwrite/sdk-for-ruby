# frozen_string_literal: true

module Appwrite
    module Models
        class SsoDomain
            attr_reader :id
            attr_reader :created_at
            attr_reader :updated_at
            attr_reader :team_id
            attr_reader :domain
            attr_reader :status
            attr_reader :record_name
            attr_reader :record_value

            def initialize(
                id:,
                created_at:,
                updated_at:,
                team_id:,
                domain:,
                status:,
                record_name:,
                record_value:
            )
                @id = id
                @created_at = created_at
                @updated_at = updated_at
                @team_id = team_id
                @domain = domain
                @status = validate_status(status)
                @record_name = record_name
                @record_value = record_value
            end

            def self.from(map:)
                map = { "$id" => "", "$createdAt" => "", "$updatedAt" => "", "teamId" => "", "domain" => "", "status" => "unverified", "recordName" => "", "recordValue" => "" }.merge(map)
                SsoDomain.new(
                    id: map["$id"],
                    created_at: map["$createdAt"],
                    updated_at: map["$updatedAt"],
                    team_id: map["teamId"],
                    domain: map["domain"],
                    status: map["status"],
                    record_name: map["recordName"],
                    record_value: map["recordValue"]
                )
            end

            def to_map
                {
                    "$id": @id,
                    "$createdAt": @created_at,
                    "$updatedAt": @updated_at,
                    "teamId": @team_id,
                    "domain": @domain,
                    "status": @status,
                    "recordName": @record_name,
                    "recordValue": @record_value
                }
            end

            private

            def validate_status(status)
                valid_status = [
                    Appwrite::Enums::SsoDomainStatus::UNVERIFIED,
                    Appwrite::Enums::SsoDomainStatus::VERIFIED,
                ]

                unless valid_status.include?(status)
                    raise ArgumentError, "Invalid " + status + ". Must be one of: " + valid_status.join(', ')
                end

                status
            end
        end
    end
end
