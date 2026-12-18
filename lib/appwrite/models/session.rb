# frozen_string_literal: true

module Appwrite
    module Models
        class Session
            attr_reader :id
            attr_reader :created_at
            attr_reader :updated_at
            attr_reader :user_id
            attr_reader :user_name
            attr_reader :expire
            attr_reader :provider
            attr_reader :provider_uid
            attr_reader :provider_access_token
            attr_reader :provider_access_token_expiry
            attr_reader :provider_refresh_token
            attr_reader :ip
            attr_reader :os_code
            attr_reader :os_name
            attr_reader :os_version
            attr_reader :client_type
            attr_reader :client_code
            attr_reader :client_name
            attr_reader :client_version
            attr_reader :client_engine
            attr_reader :client_engine_version
            attr_reader :device_name
            attr_reader :device_brand
            attr_reader :device_model
            attr_reader :country_code
            attr_reader :country_name
            attr_reader :current
            attr_reader :factors
            attr_reader :secret
            attr_reader :mfa_updated_at
            attr_reader :city
            attr_reader :time_zone
            attr_reader :postal_code
            attr_reader :latitude
            attr_reader :longitude
            attr_reader :continent_code
            attr_reader :weather_code
            attr_reader :autonomous_system_number
            attr_reader :autonomous_system_organization
            attr_reader :connection_type
            attr_reader :connection_usage_type
            attr_reader :connection_organization
            attr_reader :isp

            def initialize(
                id:,
                created_at:,
                updated_at:,
                user_id:,
                user_name:,
                expire:,
                provider:,
                provider_uid:,
                provider_access_token:,
                provider_access_token_expiry:,
                provider_refresh_token:,
                ip:,
                os_code:,
                os_name:,
                os_version:,
                client_type:,
                client_code:,
                client_name:,
                client_version:,
                client_engine:,
                client_engine_version:,
                device_name:,
                device_brand:,
                device_model:,
                country_code:,
                country_name:,
                current:,
                factors:,
                secret:,
                mfa_updated_at:,
                city: nil,
                time_zone: nil,
                postal_code: nil,
                latitude: nil,
                longitude: nil,
                continent_code: nil,
                weather_code: nil,
                autonomous_system_number: nil,
                autonomous_system_organization: nil,
                connection_type: nil,
                connection_usage_type: nil,
                connection_organization: nil,
                isp: nil
            )
                @id = id
                @created_at = created_at
                @updated_at = updated_at
                @user_id = user_id
                @user_name = user_name
                @expire = expire
                @provider = provider
                @provider_uid = provider_uid
                @provider_access_token = provider_access_token
                @provider_access_token_expiry = provider_access_token_expiry
                @provider_refresh_token = provider_refresh_token
                @ip = ip
                @os_code = os_code
                @os_name = os_name
                @os_version = os_version
                @client_type = client_type
                @client_code = client_code
                @client_name = client_name
                @client_version = client_version
                @client_engine = client_engine
                @client_engine_version = client_engine_version
                @device_name = device_name
                @device_brand = device_brand
                @device_model = device_model
                @country_code = country_code
                @country_name = country_name
                @current = current
                @factors = factors
                @secret = secret
                @mfa_updated_at = mfa_updated_at
                @city = city
                @time_zone = time_zone
                @postal_code = postal_code
                @latitude = latitude
                @longitude = longitude
                @continent_code = continent_code
                @weather_code = weather_code
                @autonomous_system_number = autonomous_system_number
                @autonomous_system_organization = autonomous_system_organization
                @connection_type = connection_type
                @connection_usage_type = connection_usage_type
                @connection_organization = connection_organization
                @isp = isp
            end

            def self.from(map:)
                map = { "$id" => "", "$createdAt" => "", "$updatedAt" => "", "userId" => "", "userName" => "", "expire" => "", "provider" => "", "providerUid" => "", "providerAccessToken" => "", "providerAccessTokenExpiry" => "", "providerRefreshToken" => "", "ip" => "", "osCode" => "", "osName" => "", "osVersion" => "", "clientType" => "", "clientCode" => "", "clientName" => "", "clientVersion" => "", "clientEngine" => "", "clientEngineVersion" => "", "deviceName" => "", "deviceBrand" => "", "deviceModel" => "", "countryCode" => "", "countryName" => "", "current" => false, "factors" => [], "secret" => "", "mfaUpdatedAt" => "" }.merge(map)
                Session.new(
                    id: map["$id"],
                    created_at: map["$createdAt"],
                    updated_at: map["$updatedAt"],
                    user_id: map["userId"],
                    user_name: map["userName"],
                    expire: map["expire"],
                    provider: map["provider"],
                    provider_uid: map["providerUid"],
                    provider_access_token: map["providerAccessToken"],
                    provider_access_token_expiry: map["providerAccessTokenExpiry"],
                    provider_refresh_token: map["providerRefreshToken"],
                    ip: map["ip"],
                    os_code: map["osCode"],
                    os_name: map["osName"],
                    os_version: map["osVersion"],
                    client_type: map["clientType"],
                    client_code: map["clientCode"],
                    client_name: map["clientName"],
                    client_version: map["clientVersion"],
                    client_engine: map["clientEngine"],
                    client_engine_version: map["clientEngineVersion"],
                    device_name: map["deviceName"],
                    device_brand: map["deviceBrand"],
                    device_model: map["deviceModel"],
                    country_code: map["countryCode"],
                    country_name: map["countryName"],
                    current: map["current"],
                    factors: map["factors"],
                    secret: map["secret"],
                    mfa_updated_at: map["mfaUpdatedAt"],
                    city: map["city"],
                    time_zone: map["timeZone"],
                    postal_code: map["postalCode"],
                    latitude: map["latitude"],
                    longitude: map["longitude"],
                    continent_code: map["continentCode"],
                    weather_code: map["weatherCode"],
                    autonomous_system_number: map["autonomousSystemNumber"],
                    autonomous_system_organization: map["autonomousSystemOrganization"],
                    connection_type: map["connectionType"],
                    connection_usage_type: map["connectionUsageType"],
                    connection_organization: map["connectionOrganization"],
                    isp: map["isp"]
                )
            end

            def to_map
                {
                    "$id": @id,
                    "$createdAt": @created_at,
                    "$updatedAt": @updated_at,
                    "userId": @user_id,
                    "userName": @user_name,
                    "expire": @expire,
                    "provider": @provider,
                    "providerUid": @provider_uid,
                    "providerAccessToken": @provider_access_token,
                    "providerAccessTokenExpiry": @provider_access_token_expiry,
                    "providerRefreshToken": @provider_refresh_token,
                    "ip": @ip,
                    "osCode": @os_code,
                    "osName": @os_name,
                    "osVersion": @os_version,
                    "clientType": @client_type,
                    "clientCode": @client_code,
                    "clientName": @client_name,
                    "clientVersion": @client_version,
                    "clientEngine": @client_engine,
                    "clientEngineVersion": @client_engine_version,
                    "deviceName": @device_name,
                    "deviceBrand": @device_brand,
                    "deviceModel": @device_model,
                    "countryCode": @country_code,
                    "countryName": @country_name,
                    "current": @current,
                    "factors": @factors,
                    "secret": @secret,
                    "mfaUpdatedAt": @mfa_updated_at,
                    "city": @city,
                    "timeZone": @time_zone,
                    "postalCode": @postal_code,
                    "latitude": @latitude,
                    "longitude": @longitude,
                    "continentCode": @continent_code,
                    "weatherCode": @weather_code,
                    "autonomousSystemNumber": @autonomous_system_number,
                    "autonomousSystemOrganization": @autonomous_system_organization,
                    "connectionType": @connection_type,
                    "connectionUsageType": @connection_usage_type,
                    "connectionOrganization": @connection_organization,
                    "isp": @isp
                }
            end
        end
    end
end
