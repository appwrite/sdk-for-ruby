# frozen_string_literal: true

module Appwrite
    module Models
        class AdditionalResource
            attr_reader :name
            attr_reader :unit
            attr_reader :currency
            attr_reader :price
            attr_reader :value
            attr_reader :multiplier
            attr_reader :invoice_desc

            def initialize(
                name:,
                unit:,
                currency:,
                price:,
                value:,
                multiplier: nil,
                invoice_desc:
            )
                @name = name
                @unit = unit
                @currency = currency
                @price = price
                @value = value
                @multiplier = multiplier
                @invoice_desc = invoice_desc
            end

            def self.from(map:)
                map = { "name" => "", "unit" => "", "currency" => "", "price" => 0, "value" => 0, "invoiceDesc" => "" }.merge(map)
                AdditionalResource.new(
                    name: map["name"],
                    unit: map["unit"],
                    currency: map["currency"],
                    price: map["price"],
                    value: map["value"],
                    multiplier: map["multiplier"],
                    invoice_desc: map["invoiceDesc"]
                )
            end

            def to_map
                {
                    "name": @name,
                    "unit": @unit,
                    "currency": @currency,
                    "price": @price,
                    "value": @value,
                    "multiplier": @multiplier,
                    "invoiceDesc": @invoice_desc
                }
            end
        end
    end
end
