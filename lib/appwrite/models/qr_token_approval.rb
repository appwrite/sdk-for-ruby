# frozen_string_literal: true

module Appwrite
    module Models
        class QrTokenApproval
            attr_reader :token_id
            attr_reader :status
            attr_reader :user_id

            def initialize(
                token_id:,
                status:,
                user_id:
            )
                @token_id = token_id
                @status = status
                @user_id = user_id
            end

            def self.from(map:)
                map = { "tokenId" => "", "status" => "pending", "userId" => "" }.merge(map)
                QrTokenApproval.new(
                    token_id: map["tokenId"],
                    status: map["status"],
                    user_id: map["userId"]
                )
            end

            def to_map
                {
                    "tokenId": @token_id,
                    "status": @status,
                    "userId": @user_id
                }
            end
        end
    end
end
