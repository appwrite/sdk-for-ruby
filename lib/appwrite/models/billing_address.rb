# frozen_string_literal: true

module Appwrite
    module Models
        class BillingAddress
            attr_reader :id
            attr_reader :user_id
            attr_reader :street_address
            attr_reader :address_line2
            attr_reader :country
            attr_reader :city
            attr_reader :state
            attr_reader :postal_code

            def initialize(
                id:,
                user_id:,
                street_address:,
                address_line2: nil,
                country:,
                city:,
                state: nil,
                postal_code: nil
            )
                @id = id
                @user_id = user_id
                @street_address = street_address
                @address_line2 = address_line2
                @country = country
                @city = city
                @state = state
                @postal_code = postal_code
            end

            def self.from(map:)
                map = { "$id" => "", "userId" => "", "streetAddress" => "", "country" => "", "city" => "" }.merge(map)
                BillingAddress.new(
                    id: map["$id"],
                    user_id: map["userId"],
                    street_address: map["streetAddress"],
                    address_line2: map["addressLine2"],
                    country: map["country"],
                    city: map["city"],
                    state: map["state"],
                    postal_code: map["postalCode"]
                )
            end

            def to_map
                {
                    "$id": @id,
                    "userId": @user_id,
                    "streetAddress": @street_address,
                    "addressLine2": @address_line2,
                    "country": @country,
                    "city": @city,
                    "state": @state,
                    "postalCode": @postal_code
                }
            end
        end
    end
end
