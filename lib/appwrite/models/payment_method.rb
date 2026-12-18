# frozen_string_literal: true

module Appwrite
    module Models
        class PaymentMethod
            attr_reader :id
            attr_reader :created_at
            attr_reader :updated_at
            attr_reader :permissions
            attr_reader :provider_method_id
            attr_reader :client_secret
            attr_reader :provider_user_id
            attr_reader :user_id
            attr_reader :expiry_month
            attr_reader :expiry_year
            attr_reader :last4
            attr_reader :brand
            attr_reader :name
            attr_reader :mandate_id
            attr_reader :country
            attr_reader :state
            attr_reader :billing_address
            attr_reader :last_error
            attr_reader :default
            attr_reader :expired
            attr_reader :failed

            def initialize(
                id:,
                created_at:,
                updated_at:,
                permissions:,
                provider_method_id:,
                client_secret:,
                provider_user_id:,
                user_id:,
                expiry_month: nil,
                expiry_year: nil,
                last4: nil,
                brand: nil,
                name: nil,
                mandate_id: nil,
                country: nil,
                state: nil,
                billing_address: nil,
                last_error: nil,
                default:,
                expired:,
                failed:
            )
                @id = id
                @created_at = created_at
                @updated_at = updated_at
                @permissions = permissions
                @provider_method_id = provider_method_id
                @client_secret = client_secret
                @provider_user_id = provider_user_id
                @user_id = user_id
                @expiry_month = expiry_month
                @expiry_year = expiry_year
                @last4 = last4
                @brand = brand
                @name = name
                @mandate_id = mandate_id
                @country = country
                @state = state
                @billing_address = billing_address
                @last_error = last_error
                @default = default
                @expired = expired
                @failed = failed
            end

            def self.from(map:)
                map = { "$id" => "", "$createdAt" => "", "$updatedAt" => "", "$permissions" => [], "providerMethodId" => "", "clientSecret" => "", "providerUserId" => "", "userId" => "", "default" => false }.merge(map)
                PaymentMethod.new(
                    id: map["$id"],
                    created_at: map["$createdAt"],
                    updated_at: map["$updatedAt"],
                    permissions: map["$permissions"],
                    provider_method_id: map["providerMethodId"],
                    client_secret: map["clientSecret"],
                    provider_user_id: map["providerUserId"],
                    user_id: map["userId"],
                    expiry_month: map["expiryMonth"],
                    expiry_year: map["expiryYear"],
                    last4: map["last4"],
                    brand: map["brand"],
                    name: map["name"],
                    mandate_id: map["mandateId"],
                    country: map["country"],
                    state: map["state"],
                    billing_address: map["billingAddress"].nil? ? nil : BillingAddress.from(map: map["billingAddress"]),
                    last_error: map["lastError"],
                    default: map["default"],
                    expired: map["expired"],
                    failed: map["failed"]
                )
            end

            def to_map
                {
                    "$id": @id,
                    "$createdAt": @created_at,
                    "$updatedAt": @updated_at,
                    "$permissions": @permissions,
                    "providerMethodId": @provider_method_id,
                    "clientSecret": @client_secret,
                    "providerUserId": @provider_user_id,
                    "userId": @user_id,
                    "expiryMonth": @expiry_month,
                    "expiryYear": @expiry_year,
                    "last4": @last4,
                    "brand": @brand,
                    "name": @name,
                    "mandateId": @mandate_id,
                    "country": @country,
                    "state": @state,
                    "billingAddress": @billing_address&.to_map,
                    "lastError": @last_error,
                    "default": @default,
                    "expired": @expired,
                    "failed": @failed
                }
            end
        end
    end
end
