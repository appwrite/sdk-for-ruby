# frozen_string_literal: true

module Appwrite
    class Project < Service
        def initialize(client)
            @client = client
        end

        # Get a project.
        #
        #
        # @return [Project]
        def get()
            api_path = '/project'

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Delete a project.
        #
        #
        # @return []
        def delete()
            api_path = '/project'

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'DELETE',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # Update properties of a specific auth method. Use this endpoint to enable or
        # disable a method in your project.
        #
        # @param [ProjectAuthMethodId] method_id Auth Method ID. Possible values: email-password,magic-url,email-otp,anonymous,invites,jwt,phone,passkey,qr,ldap
        # @param [] enabled Auth method status.
        #
        # @return [Project]
        def update_auth_method(
            method_id:,
            enabled:
        )
            if method_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "methodId"')
            end

            if enabled.nil?
                raise Appwrite::Exception.new('Missing required parameter: "enabled"')
            end

            api_path = '/project/auth-methods/{methodId}'
                .gsub('{methodId}', @client.encode_path(method_id))

            api_params = {
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Get a list of all environments of the project. You can use the query params
        # to filter your results. An environment is listed by its ID, the one passed
        # in the `X-Appwrite-Environment` header to act in it.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: $id, name, search
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [EnvironmentList]
        def list_environments(
            queries: nil,
            total: nil
        )
            api_path = '/project/environments'

            api_params = {
                queries: queries,
                total: total,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::EnvironmentList
            )
        end

        # Create a new environment of the project. An environment is a separate
        # project in the same organization and region, with its own resources and
        # users. Its usage is billed under the project it belongs to. Requests act in
        # the environment when they carry the project&#039;s ID in the
        # `X-Appwrite-Project` header and the environment&#039;s ID in the
        # `X-Appwrite-Environment` header; the environment has no project ID of its
        # own to pass.
        #
        # Pass `resources` to copy the project into the environment. The environment
        # is returned at once and the copy runs as a migration of the environment,
        # listed by its migrations routes and announced on its `migrations.*`
        # realtime events; a resource whose ID can be chosen keeps it. Users are
        # copied newest first and at most 90 of them, so the environment keeps room
        # under its limit of 100 users for test accounts, and the memberships of
        # users left behind are not copied.
        #
        # @param [String] environment_id Environment ID, unique within the project and passed in the `X-Appwrite-Environment` header to act in the environment. Choose a custom ID such as `staging`, or generate a random ID with `ID.unique()`. Valid chars are a-z, 0-9, and hyphen. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] name Environment name. Max length: 128 chars.
        # @param [Array] resources Resources to copy from the project into the environment, by type. A structural type such as `database`, `table`, `column`, `index`, `bucket`, `team`, `function` or `site` copies the structure and its settings; `row`, `file`, `user`, `membership`, `deployment` and `site-deployment` copy what it holds. A function or site is copied with its active deployment; add `deployment` or `site-deployment` to copy every deployment. Users are copied newest first and at most 90 of them, leaving room under the limit of 100 users of an environment for test accounts; the memberships of users left behind are not copied. Leave empty for an empty environment. Maximum of 100 types.
        #
        # @return [Environment]
        def create_environment(
            environment_id:,
            name:,
            resources: nil
        )
            if environment_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "environmentId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            api_path = '/project/environments'

            api_params = {
                environmentId: environment_id,
                name: name,
                resources: resources,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Environment
            )
        end

        # Get an environment of the project by its ID, the one passed in the
        # `X-Appwrite-Environment` header to act in it.
        #
        # @param [String] environment_id Environment ID.
        #
        # @return [Environment]
        def get_environment(
            environment_id:
        )
            if environment_id.nil? || environment_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "environmentId"')
            end

            api_path = '/project/environments/{environmentId}'
                .gsub('{environmentId}', @client.encode_path(environment_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Environment
            )
        end

        # Update the name of an environment of the project. The environment ID cannot
        # be changed.
        #
        # @param [String] environment_id Environment ID.
        # @param [String] name Environment name. Max length: 128 chars.
        #
        # @return [Environment]
        def update_environment(
            environment_id:,
            name:
        )
            if environment_id.nil? || environment_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "environmentId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            api_path = '/project/environments/{environmentId}'
                .gsub('{environmentId}', @client.encode_path(environment_id))

            api_params = {
                name: name,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Environment
            )
        end

        # Delete an environment of the project, with all of its resources and users.
        #
        # @param [String] environment_id Environment ID.
        #
        # @return []
        def delete_environment(
            environment_id:
        )
            if environment_id.nil? || environment_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "environmentId"')
            end

            api_path = '/project/environments/{environmentId}'
                .gsub('{environmentId}', @client.encode_path(environment_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'DELETE',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # Get a list of all API keys from the current project.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: expire, accessedAt, name, scopes
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [KeyList]
        def list_keys(
            queries: nil,
            total: nil
        )
            api_path = '/project/keys'

            api_params = {
                queries: queries,
                total: total,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::KeyList
            )
        end

        # Create a new ephemeral API key. It&#039;s recommended to have multiple API keys
        # with strict scopes for separate functions within your project.
        #
        # You can also create a standard API key if you need a longer-lived key
        # instead.
        #
        # @param [Array] scopes Key scopes list. Maximum of 200 scopes are allowed.
        # @param [Integer] duration Time in seconds before ephemeral key expires. Maximum duration is 3600 seconds.
        #
        # @return [EphemeralKey]
        def create_ephemeral_key(
            scopes:,
            duration:
        )
            if scopes.nil?
                raise Appwrite::Exception.new('Missing required parameter: "scopes"')
            end

            if duration.nil?
                raise Appwrite::Exception.new('Missing required parameter: "duration"')
            end

            api_path = '/project/keys/ephemeral'

            api_params = {
                scopes: scopes,
                duration: duration,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::EphemeralKey
            )
        end

        # Get a key by its unique ID.
        #
        # @param [String] key_id Key ID.
        #
        # @return [Key]
        def get_key(
            key_id:
        )
            if key_id.nil? || key_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "keyId"')
            end

            api_path = '/project/keys/{keyId}'
                .gsub('{keyId}', @client.encode_path(key_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Key
            )
        end

        # Update a key by its unique ID. Use this endpoint to update the name,
        # scopes, or expiration time of an API key.
        #
        # @param [String] key_id Key ID.
        # @param [String] name Key name. Max length: 128 chars.
        # @param [Array] scopes Key scopes list. Maximum of 200 scopes are allowed.
        # @param [String] expire Expiration time in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format. Use null for unlimited expiration.
        # @param [String] description Optional description for the key.
        #
        # @return [Key]
        def update_key(
            key_id:,
            name:,
            scopes:,
            expire: nil,
            description: nil
        )
            if key_id.nil? || key_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "keyId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if scopes.nil?
                raise Appwrite::Exception.new('Missing required parameter: "scopes"')
            end

            api_path = '/project/keys/{keyId}'
                .gsub('{keyId}', @client.encode_path(key_id))

            api_params = {
                name: name,
                scopes: scopes,
                expire: expire,
                description: description,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PUT',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Key
            )
        end

        # Delete a key by its unique ID. Once deleted, the key can no longer be used
        # to authenticate API calls.
        #
        # @param [String] key_id Key ID.
        #
        # @return []
        def delete_key(
            key_id:
        )
            if key_id.nil? || key_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "keyId"')
            end

            api_path = '/project/keys/{keyId}'
                .gsub('{keyId}', @client.encode_path(key_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'DELETE',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # Update the project labels. Labels can be used to easily filter projects in
        # an organization.
        #
        # @param [Array] labels Array of project labels. Replaces the previous labels. Maximum of 1000 labels are allowed, each up to 36 alphanumeric characters long.
        #
        # @return [Project]
        def update_labels(
            labels:
        )
            if labels.nil?
                raise Appwrite::Exception.new('Missing required parameter: "labels"')
            end

            api_path = '/project/labels'

            api_params = {
                labels: labels,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PUT',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Update the LDAP configuration for your project. Use this endpoint to
        # connect your project to an LDAP directory, such as OpenLDAP or Active
        # Directory, so users can sign in with their directory credentials. Omitted
        # parameters keep their stored value. Enabling LDAP connects to the directory
        # and binds as the service account, so a project cannot be left enabled with
        # a configuration that cannot sign anyone in.
        #
        # @param [] enabled Enable or disable LDAP sign-in. Enabling connects to the directory to validate the configuration.
        # @param [Array] hosts Directory hostnames or IP addresses, tried in order until one answers. IPv6 addresses can be written with or without square brackets. Maximum of 10 hosts are allowed. For example: [&quot;ldap.example.com&quot;]
        # @param [Integer] port Directory port. Defaults to 636 for LDAPS and 389 otherwise.
        # @param [ProjectLDAPEncryption] encryption Transport encryption. Use &quot;ldaps&quot; for TLS from the first byte, &quot;starttls&quot; to upgrade a plain connection, or &quot;none&quot; for a trusted network only. Allowed values are: none, ldaps, starttls. Defaults to ldaps.
        # @param [] verification Certificate verification, false for disabled or true for enabled. Defaults to true. Has no effect when encryption is none.
        # @param [String] certificate Certificate in PEM format of the authority that signed the directory certificate, or the directory certificate itself when it is self-signed. Several certificates can be given one after another. Leave empty to use the system trust store. Pass an empty string to clear a previously set value.
        # @param [Integer] timeout Seconds to wait for the directory to connect and answer each operation. Maximum is 30 seconds. Defaults to 10.
        # @param [String] base_dn Subtree the user search starts from. For example: ou=people,dc=example,dc=com
        # @param [String] bind_dn Service account used to search for users. Pass an empty string if the directory allows anonymous search. For example: cn=appwrite,ou=services,dc=example,dc=com
        # @param [String] bind_password Service account password. This property is stored securely and cannot be read in future (write-only). Required again when hosts, port, encryption, verification, certificate or bindDn change.
        # @param [String] user_filter LDAP filter that finds the user signing in. {username} is replaced with the username they enter and must appear at least once. Pass an empty string to use the default, (uid={username}). For example: (sAMAccountName={username}) on Active Directory, or (|(uid={username})(mail={username})) to accept a username or an email address.
        # @param [String] required_group_dn Group a user must belong to in order to sign in, checked on every sign-in. Pass an empty string to allow every user the directory authenticates. For example: cn=staff,ou=groups,dc=example,dc=com
        # @param [String] id_attribute Attribute holding the identifier that stays the same when an entry is renamed or moved. Defaults to entryUUID; use objectGUID on Active Directory.
        # @param [String] email_attribute Attribute holding the email address. Defaults to mail.
        # @param [String] name_attribute Attribute holding the display name. Defaults to cn.
        # @param [String] phone_attribute Attribute holding the phone number, in international format. Leave empty, the default, to leave the phone unmapped. For example: mobile
        #
        # @return [Project]
        def update_ldap(
            enabled: nil,
            hosts: nil,
            port: nil,
            encryption: nil,
            verification: nil,
            certificate: nil,
            timeout: nil,
            base_dn: nil,
            bind_dn: nil,
            bind_password: nil,
            user_filter: nil,
            required_group_dn: nil,
            id_attribute: nil,
            email_attribute: nil,
            name_attribute: nil,
            phone_attribute: nil
        )
            api_path = '/project/ldap'

            api_params = {
                enabled: enabled,
                hosts: hosts,
                port: port,
                encryption: encryption,
                verification: verification,
                certificate: certificate,
                timeout: timeout,
                baseDn: base_dn,
                bindDn: bind_dn,
                bindPassword: bind_password,
                userFilter: user_filter,
                requiredGroupDn: required_group_dn,
                idAttribute: id_attribute,
                emailAttribute: email_attribute,
                nameAttribute: name_attribute,
                phoneAttribute: phone_attribute,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Test the stored LDAP configuration against the directory without signing
        # anyone in. Connects to the directory, binds as the service account and
        # reads the base DN. Pass a username to also look the user up and check the
        # required group, and a password to also verify it. The error names the step
        # that failed.
        #
        # @param [String] username Username to look up in the directory. Leave empty to test the connection and service account only.
        # @param [String] password Password of the user to verify. Only used together with a username.
        #
        # @return []
        def create_ldap_test(
            username: nil,
            password: nil
        )
            api_path = '/project/ldap/tests'

            api_params = {
                username: username,
                password: password,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # Get a list of all mock phones in the project. This endpoint returns an
        # array of all mock phones and their OTPs.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Only supported methods are limit and offset
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [MockNumberList]
        def list_mock_phones(
            queries: nil,
            total: nil
        )
            api_path = '/project/mock-phones'

            api_params = {
                queries: queries,
                total: total,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::MockNumberList
            )
        end

        # Create a new mock phone for your project. Use this endpoint to register a
        # mock phone number and its sign-in OTP for your testers.
        #
        # @param [String] number Phone number to associate with the mock phone. Must be a valid E.164 formatted phone number.
        # @param [String] otp One-time password (OTP) to associate with the mock phone. Must be a 6-digit numeric code.
        #
        # @return [MockNumber]
        def create_mock_phone(
            number:,
            otp:
        )
            if number.nil?
                raise Appwrite::Exception.new('Missing required parameter: "number"')
            end

            if otp.nil?
                raise Appwrite::Exception.new('Missing required parameter: "otp"')
            end

            api_path = '/project/mock-phones'

            api_params = {
                number: number,
                otp: otp,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::MockNumber
            )
        end

        # Get a mock phone by its unique number. This endpoint returns the mock
        # phone&#039;s OTP.
        #
        # @param [String] number Phone number associated with the mock phone. Must be a valid E.164 formatted phone number.
        #
        # @return [MockNumber]
        def get_mock_phone(
            number:
        )
            if number.nil? || number == ''
                raise Appwrite::Exception.new('Missing required parameter: "number"')
            end

            api_path = '/project/mock-phones/{number}'
                .gsub('{number}', @client.encode_path(number))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::MockNumber
            )
        end

        # Update a mock phone by its unique number. Use this endpoint to update the
        # mock phone&#039;s OTP.
        #
        # @param [String] number Phone number associated with the mock phone. Must be a valid E.164 formatted phone number.
        # @param [String] otp One-time password (OTP) to associate with the mock phone. Must be a 6-digit numeric code.
        #
        # @return [MockNumber]
        def update_mock_phone(
            number:,
            otp:
        )
            if number.nil? || number == ''
                raise Appwrite::Exception.new('Missing required parameter: "number"')
            end

            if otp.nil?
                raise Appwrite::Exception.new('Missing required parameter: "otp"')
            end

            api_path = '/project/mock-phones/{number}'
                .gsub('{number}', @client.encode_path(number))

            api_params = {
                otp: otp,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PUT',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::MockNumber
            )
        end

        # Delete a mock phone by its unique number. This endpoint removes the mock
        # phone and its OTP configuration from the project.
        #
        # @param [String] number Phone number associated with the mock phone. Must be a valid E.164 formatted phone number.
        #
        # @return []
        def delete_mock_phone(
            number:
        )
            if number.nil? || number == ''
                raise Appwrite::Exception.new('Missing required parameter: "number"')
            end

            api_path = '/project/mock-phones/{number}'
                .gsub('{number}', @client.encode_path(number))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'DELETE',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # Get a list of all OAuth2 providers supported by the server, along with the
        # project&#039;s configuration for each. Credential fields are write-only and
        # always returned empty.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: $id, enabled
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [OAuth2ProviderList]
        def list_o_auth2_providers(
            queries: nil,
            total: nil
        )
            api_path = '/project/oauth2'

            api_params = {
                queries: queries,
                total: total,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2ProviderList
            )
        end

        # Update the OAuth2 server (OIDC provider) configuration.
        #
        # @param [] enabled Enable or disable the OAuth2 server.
        # @param [String] authorization_url URL to your application with consent screen.
        # @param [Array] scopes List of allowed OAuth2 scopes. Maximum of 100 scopes are allowed, each up to 128 characters long.
        # @param [Array] authorization_details_types List of accepted `authorization_details` types. Maximum of 100 types are allowed, each up to 128 characters long.
        # @param [Integer] access_token_duration Access token duration in seconds for confidential clients (server-side apps that authenticate with a client secret). Leave empty to use default 8 hours.
        # @param [Integer] refresh_token_duration Refresh token duration in seconds for confidential clients (server-side apps that authenticate with a client secret). Leave empty to use default 1 year.
        # @param [Integer] public_access_token_duration Access token duration in seconds for public clients (SPAs, mobile, and native apps that cannot keep a client secret). Leave empty to use default 1 hour.
        # @param [Integer] public_refresh_token_duration Refresh token duration in seconds for public clients (SPAs, mobile, and native apps that cannot keep a client secret). Leave empty to use default 30 days.
        # @param [Integer] installation_access_token_duration Access token duration in seconds for app installation access tokens. Leave empty to use default 1 hour.
        # @param [] confidential_pkce When enabled, PKCE is required for confidential clients (server-side flows using client_secret). PKCE is always required for public clients regardless of this setting.
        # @param [String] verification_url URL to your application page where users enter the device flow user code. Required to enable the Device Authorization Grant.
        # @param [Integer] user_code_length Number of characters in the device flow user code, excluding the formatting separator. Shorter codes are easier to type but weaker; pair short codes with short expiry. Leave empty to use default 8.
        # @param [String] user_code_format Character set for device flow user codes: `numeric` (digits only — best for numeric keypads and TV remotes), `alphabetic` (letters only), or `alphanumeric` (letters and digits — highest entropy per character). Defaults to `alphanumeric`.
        # @param [Integer] device_code_duration Lifetime in seconds of device flow device codes and user codes. Device codes are intentionally short-lived. Leave empty to use default 600.
        # @param [Array] default_scopes List of OAuth2 scopes used when an authorization request omits the scope parameter. Every default scope must also be allowed by the OAuth2 server. Maximum of 100 scopes are allowed, each up to 128 characters long.
        # @param [Array] installation_scopes List of scopes an application may request when installed on a team. Omitting the parameter clears the list, so no installation scopes can be granted. Maximum of 100 scopes are allowed, each up to 128 characters long.
        #
        # @return [Project]
        def update_o_auth2_server(
            enabled:,
            authorization_url:,
            scopes: nil,
            authorization_details_types: nil,
            access_token_duration: nil,
            refresh_token_duration: nil,
            public_access_token_duration: nil,
            public_refresh_token_duration: nil,
            installation_access_token_duration: nil,
            confidential_pkce: nil,
            verification_url: nil,
            user_code_length: nil,
            user_code_format: nil,
            device_code_duration: nil,
            default_scopes: nil,
            installation_scopes: nil
        )
            if enabled.nil?
                raise Appwrite::Exception.new('Missing required parameter: "enabled"')
            end

            if authorization_url.nil?
                raise Appwrite::Exception.new('Missing required parameter: "authorizationUrl"')
            end

            api_path = '/project/oauth2-server'

            api_params = {
                enabled: enabled,
                authorizationUrl: authorization_url,
                scopes: scopes,
                authorizationDetailsTypes: authorization_details_types,
                accessTokenDuration: access_token_duration,
                refreshTokenDuration: refresh_token_duration,
                publicAccessTokenDuration: public_access_token_duration,
                publicRefreshTokenDuration: public_refresh_token_duration,
                installationAccessTokenDuration: installation_access_token_duration,
                confidentialPkce: confidential_pkce,
                verificationUrl: verification_url,
                userCodeLength: user_code_length,
                userCodeFormat: user_code_format,
                deviceCodeDuration: device_code_duration,
                defaultScopes: default_scopes,
                installationScopes: installation_scopes,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PUT',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Update the project OAuth2 Amazon configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Amazon OAuth2 app. For example: amzn1.application-oa2-client.87400c00000000000000000000063d5b2
        # @param [String] client_secret &#039;Client Secret&#039; of Amazon OAuth2 app. For example: 79ffe4000000000000000000000000000000000000000000000000000002de55
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Amazon]
        def update_o_auth2_amazon(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/amazon'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Amazon
            )
        end

        # Update the project OAuth2 Apple configuration.
        #
        # @param [String] service_id &#039;Service ID&#039; of Apple OAuth2 app. For example: ip.appwrite.app.web
        # @param [String] key_id &#039;Key ID&#039; of Apple OAuth2 app. For example: P4000000N8
        # @param [String] team_id &#039;Team ID&#039; of Apple OAuth2 app. For example: D4000000R6
        # @param [String] p8_file Contents of the Apple OAuth2 app .p8 private key file. The secret key wrapped by the PEM markers is 200 characters long. For example: -----BEGIN PRIVATE KEY-----MIGTAg...jy2Xbna-----END PRIVATE KEY-----
        # @param [] enabled Browser-based OAuth2 sign-in status. Set to true to enable new session creation through the redirect flow. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid. Has no effect on native sign-in, which is controlled by nativeEnabled only.
        # @param [Array] native_client_ids App bundle IDs accepted as ID token audiences for native Sign in with Apple. For example: com.example.app. Together with the Services ID, these are the only client IDs whose tokens are trusted. Pass an empty array to clear the list.
        # @param [] native_enabled Native Sign in with Apple status. This is the only switch for creating sessions from ID tokens obtained on device and is independent of enabled. Needs a Services ID or at least one native client ID to match tokens against, but no key or team ID: this method verifies a signature rather than redeeming an authorization code.
        #
        # @return [OAuth2Apple]
        def update_o_auth2_apple(
            service_id: nil,
            key_id: nil,
            team_id: nil,
            p8_file: nil,
            enabled: nil,
            native_client_ids: nil,
            native_enabled: nil
        )
            api_path = '/project/oauth2/apple'

            api_params = {
                serviceId: service_id,
                keyId: key_id,
                teamId: team_id,
                p8File: p8_file,
                enabled: enabled,
                nativeClientIds: native_client_ids,
                nativeEnabled: native_enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Apple
            )
        end

        # Update the project OAuth2 Appwrite configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Appwrite OAuth2 app. For example: 6a42000000000000b5a0
        # @param [String] client_secret &#039;Client Secret&#039; of Appwrite OAuth2 app. For example: b86afd000000000000000000000000000000000000000000000000000ced5f93
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Appwrite]
        def update_o_auth2_appwrite(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/appwrite'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Appwrite
            )
        end

        # Update the project OAuth2 Atlassian configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Atlassian OAuth2 app. For example: uQ7mZ3s0000000000000000000000000
        # @param [String] client_secret &#039;Client Secret&#039; of Atlassian OAuth2 app. For example: ATOA0000000000000000000000000000000000000000000000000000000000000000000000
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Atlassian]
        def update_o_auth2_atlassian(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/atlassian'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Atlassian
            )
        end

        # Update the project OAuth2 Auth0 configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Auth0 OAuth2 app. For example: OaOkIA000000000000000000005KLSYq
        # @param [String] client_secret &#039;Client Secret&#039; of Auth0 OAuth2 app. For example: zXz0000-00000000000000000000000000000-00000000000000000000PJafnF
        # @param [String] endpoint Domain of Auth0 instance. For example: example.us.auth0.com
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        # @param [Array] prompt Array of Auth0 OAuth2 prompt values. If &quot;none&quot; is included, it must be the only element. &quot;none&quot; means: don&#039;t display any authentication or consent screens. &quot;login&quot; means: prompt the user to re-authenticate. &quot;consent&quot; means: prompt the user for consent. Pass an empty array to use the Auth0 default.
        #
        # @return [OAuth2Auth0]
        def update_o_auth2_auth0(
            client_id: nil,
            client_secret: nil,
            endpoint: nil,
            enabled: nil,
            prompt: nil
        )
            api_path = '/project/oauth2/auth0'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                endpoint: endpoint,
                enabled: enabled,
                prompt: prompt,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Auth0
            )
        end

        # Update the project OAuth2 Authentik configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Authentik OAuth2 app. For example: dTKOPa0000000000000000000000000000e7G8hv
        # @param [String] client_secret &#039;Client Secret&#039; of Authentik OAuth2 app. For example: ntQadq000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000Hp5WK
        # @param [String] endpoint Domain of Authentik instance. For example: example.authentik.com
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Authentik]
        def update_o_auth2_authentik(
            client_id: nil,
            client_secret: nil,
            endpoint: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/authentik'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                endpoint: endpoint,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Authentik
            )
        end

        # Update the project OAuth2 Autodesk configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Autodesk OAuth2 app. For example: 5zw90v00000000000000000000kVYXN7
        # @param [String] client_secret &#039;Client Secret&#039; of Autodesk OAuth2 app. For example: 7I000000000000MW
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Autodesk]
        def update_o_auth2_autodesk(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/autodesk'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Autodesk
            )
        end

        # Update the project OAuth2 Bird configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Bird OAuth2 app. For example: oac_01m7sv000000000000008r9qt6
        # @param [String] client_secret &#039;Client Secret&#039; of Bird OAuth2 app. For example: D6XGgt0000000000000000000000000000000l7JvQ8
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Bird]
        def update_o_auth2_bird(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/bird'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Bird
            )
        end

        # Update the project OAuth2 Bitbucket configuration.
        #
        # @param [String] key &#039;Key&#039; of Bitbucket OAuth2 app. For example: Knt70000000000ByRc
        # @param [String] secret &#039;Secret&#039; of Bitbucket OAuth2 app. For example: NMfLZJ00000000000000000000TLQdDx
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Bitbucket]
        def update_o_auth2_bitbucket(
            key: nil,
            secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/bitbucket'

            api_params = {
                key: key,
                secret: secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Bitbucket
            )
        end

        # Update the project OAuth2 Bitly configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Bitly OAuth2 app. For example: d95151000000000000000000000000000067af9b
        # @param [String] client_secret &#039;Client Secret&#039; of Bitly OAuth2 app. For example: a13e250000000000000000000000000000d73095
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Bitly]
        def update_o_auth2_bitly(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/bitly'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Bitly
            )
        end

        # Update the project OAuth2 Box configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Box OAuth2 app. For example: deglcs00000000000000000000x2og6y
        # @param [String] client_secret &#039;Client Secret&#039; of Box OAuth2 app. For example: OKM1f100000000000000000000eshEif
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Box]
        def update_o_auth2_box(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/box'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Box
            )
        end

        # Update the project OAuth2 Clerk configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Clerk OAuth2 app. For example: 0000000000000000
        # @param [String] client_secret &#039;Client Secret&#039; of Clerk OAuth2 app. For example: 00000000000000000000000000000000
        # @param [String] endpoint Frontend API domain of the Clerk instance. For example: clerk.example.com
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Clerk]
        def update_o_auth2_clerk(
            client_id: nil,
            client_secret: nil,
            endpoint: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/clerk'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                endpoint: endpoint,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Clerk
            )
        end

        # Update the project OAuth2 Cloudflare configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Cloudflare OAuth2 app. For example: 4b866000000000000000000000c9e4e2
        # @param [String] client_secret &#039;Client Secret&#039; of Cloudflare OAuth2 app. For example: cfoc_5Q6YRl0000000000000000000000000000000000003d214f
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Cloudflare]
        def update_o_auth2_cloudflare(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/cloudflare'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Cloudflare
            )
        end

        # Update the project OAuth2 Dailymotion configuration.
        #
        # @param [String] api_key &#039;API Key&#039; of Dailymotion OAuth2 app. For example: 07a9000000000000067f
        # @param [String] api_secret &#039;API Secret&#039; of Dailymotion OAuth2 app. For example: a399a90000000000000000000000000000d90639
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Dailymotion]
        def update_o_auth2_dailymotion(
            api_key: nil,
            api_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/dailymotion'

            api_params = {
                apiKey: api_key,
                apiSecret: api_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Dailymotion
            )
        end

        # Update the project OAuth2 Discord configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Discord OAuth2 app. For example: 950722000000343754
        # @param [String] client_secret &#039;Client Secret&#039; of Discord OAuth2 app. For example: YmPXnM000000000000000000002zFg5D
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        # @param [Array] prompt Array with at most one Discord OAuth2 prompt value. &quot;none&quot; means: skip the authorization screen for users who already authorized the app with the requested scopes. &quot;consent&quot; means: ask users who already authorized the app to approve it again. Pass an empty array to use the Discord default.
        #
        # @return [OAuth2Discord]
        def update_o_auth2_discord(
            client_id: nil,
            client_secret: nil,
            enabled: nil,
            prompt: nil
        )
            api_path = '/project/oauth2/discord'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
                prompt: prompt,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Discord
            )
        end

        # Update the project OAuth2 Disqus configuration.
        #
        # @param [String] public_key &#039;Public Key, also known as API Key&#039; of Disqus OAuth2 app. For example: cgegH70000000000000000000000000000000000000000000000000000Hr1nYX
        # @param [String] secret_key &#039;Secret Key, also known as API Secret&#039; of Disqus OAuth2 app. For example: W7Bykj00000000000000000000000000000000000000000000000000003o43w9
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Disqus]
        def update_o_auth2_disqus(
            public_key: nil,
            secret_key: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/disqus'

            api_params = {
                publicKey: public_key,
                secretKey: secret_key,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Disqus
            )
        end

        # Update the project OAuth2 Dropbox configuration.
        #
        # @param [String] app_key &#039;App Key&#039; of Dropbox OAuth2 app. For example: jl000000000009t
        # @param [String] app_secret &#039;App Secret&#039; of Dropbox OAuth2 app. For example: g200000000000vw
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Dropbox]
        def update_o_auth2_dropbox(
            app_key: nil,
            app_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/dropbox'

            api_params = {
                appKey: app_key,
                appSecret: app_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Dropbox
            )
        end

        # Update the project OAuth2 Etsy configuration.
        #
        # @param [String] key_string &#039;Keystring&#039; of Etsy OAuth2 app. For example: nsgzxh0000000000008j85a2
        # @param [String] shared_secret &#039;Shared Secret&#039; of Etsy OAuth2 app. For example: tp000000ru
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Etsy]
        def update_o_auth2_etsy(
            key_string: nil,
            shared_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/etsy'

            api_params = {
                keyString: key_string,
                sharedSecret: shared_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Etsy
            )
        end

        # Update the project OAuth2 Facebook configuration.
        #
        # @param [String] app_id &#039;App ID&#039; of Facebook OAuth2 app. For example: 260600000007694
        # @param [String] app_secret &#039;App Secret&#039; of Facebook OAuth2 app. For example: 2d0b2800000000000000000000d38af4
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Facebook]
        def update_o_auth2_facebook(
            app_id: nil,
            app_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/facebook'

            api_params = {
                appId: app_id,
                appSecret: app_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Facebook
            )
        end

        # Update the project OAuth2 Figma configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Figma OAuth2 app. For example: byay5H0000000000VtiI40
        # @param [String] client_secret &#039;Client Secret&#039; of Figma OAuth2 app. For example: yEpOYn0000000000000000004iIsU5
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Figma]
        def update_o_auth2_figma(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/figma'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Figma
            )
        end

        # Update the project OAuth2 FusionAuth configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of FusionAuth OAuth2 app. For example: b2222c00-0000-0000-0000-000000862097
        # @param [String] client_secret &#039;Client Secret&#039; of FusionAuth OAuth2 app. For example: Jx4s0C0000000000000000000000000000000wGqLsc
        # @param [String] endpoint Domain of FusionAuth instance. For example: example.fusionauth.io
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2FusionAuth]
        def update_o_auth2_fusion_auth(
            client_id: nil,
            client_secret: nil,
            endpoint: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/fusionauth'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                endpoint: endpoint,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2FusionAuth
            )
        end

        # Update the project OAuth2 GitHub configuration.
        #
        # @param [String] client_id &#039;OAuth2 app Client ID, or App ID&#039; of GitHub OAuth2 app. For example: e4d87900000000540733. Example of wrong value: 370006
        # @param [String] client_secret &#039;Client Secret&#039; of GitHub OAuth2 app. For example: 5e07c00000000000000000000000000000198bcc
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        # @param [Array] prompt Array of GitHub OAuth2 prompt values. &quot;select_account&quot; means: prompt the user to select an account. Pass an empty array to use the GitHub default.
        #
        # @return [OAuth2Github]
        def update_o_auth2_git_hub(
            client_id: nil,
            client_secret: nil,
            enabled: nil,
            prompt: nil
        )
            api_path = '/project/oauth2/github'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
                prompt: prompt,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Github
            )
        end

        # Update the project OAuth2 Gitlab configuration.
        #
        # @param [String] application_id &#039;Application ID&#039; of Gitlab OAuth2 app. For example: d41ffe0000000000000000000000000000000000000000000000000000d5e252
        # @param [String] secret &#039;Secret&#039; of Gitlab OAuth2 app. For example: gloas-838cfa0000000000000000000000000000000000000000000000000000ecbb38
        # @param [String] endpoint Endpoint URL of self-hosted GitLab instance. For example: https://gitlab.com
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Gitlab]
        def update_o_auth2_gitlab(
            application_id: nil,
            secret: nil,
            endpoint: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/gitlab'

            api_params = {
                applicationId: application_id,
                secret: secret,
                endpoint: endpoint,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Gitlab
            )
        end

        # Update the project OAuth2 Google configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Google OAuth2 app. For example: 120000000095-92ifjb00000000000000000000g7ijfb.apps.googleusercontent.com
        # @param [String] client_secret &#039;Client Secret&#039; of Google OAuth2 app. For example: GOCSPX-2k8gsR0000000000000000VNahJj
        # @param [Array] prompt Array of Google OAuth2 prompt values. If &quot;none&quot; is included, it must be the only element. &quot;none&quot; means: don&#039;t display any authentication or consent screens. Must not be specified with other values. &quot;consent&quot; means: prompt the user for consent. &quot;select_account&quot; means: prompt the user to select an account.
        # @param [] enabled Browser-based OAuth2 sign-in status. Set to true to enable new session creation through the redirect flow. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid. Has no effect on native sign-in, which is controlled by nativeEnabled only.
        # @param [Array] native_client_ids Additional OAuth2 client IDs accepted as ID token audiences for native sign-in (Android and iOS client IDs). Together with the client ID, which is always accepted, these are the only client IDs whose tokens are trusted. Pass an empty array to clear the list.
        # @param [] native_enabled Native Google sign-in status. This is the only switch for creating sessions from ID tokens obtained on device and is independent of enabled. Needs a client ID or at least one native client ID to match tokens against, but no client secret: this method verifies a signature rather than redeeming an authorization code.
        #
        # @return [OAuth2Google]
        def update_o_auth2_google(
            client_id: nil,
            client_secret: nil,
            prompt: nil,
            enabled: nil,
            native_client_ids: nil,
            native_enabled: nil
        )
            api_path = '/project/oauth2/google'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                prompt: prompt,
                enabled: enabled,
                nativeClientIds: native_client_ids,
                nativeEnabled: native_enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Google
            )
        end

        # Update the project OAuth2 Hugging Face configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Hugging Face OAuth2 app. For example: 2ab9cff9-d711-40ad-a91e-b08a49c42d24
        # @param [String] client_secret &#039;Client Secret&#039; of Hugging Face OAuth2 app. For example: oauth_app_secret_wcLhRtl000000000000000000000xbNdLt
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2HuggingFace]
        def update_o_auth2_hugging_face(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/huggingface'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2HuggingFace
            )
        end

        # Update the project OAuth2 Instagram configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Instagram OAuth2 app. For example: 00000000000000000000000000000000
        # @param [String] client_secret &#039;Client Secret&#039; of Instagram OAuth2 app. For example: 00000000000000000000000000000000
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Instagram]
        def update_o_auth2_instagram(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/instagram'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Instagram
            )
        end

        # Update the project OAuth2 Kakao configuration.
        #
        # @param [String] client_id &#039;REST API key&#039; of Kakao OAuth2 app. For example: 839ff5000000000000000000013206de
        # @param [String] client_secret &#039;Client Secret&#039; of Kakao OAuth2 app. For example: jLNVOK00000000000000000000yJebea. Generate it under Kakao Login &gt; Security and set its status to enabled
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        # @param [Array] prompt Array of Kakao OAuth2 prompt values. If &quot;none&quot; is included, it must be the only element. &quot;none&quot; means: don&#039;t display any authentication or consent screens. &quot;login&quot; means: prompt the user to re-authenticate. &quot;create&quot; means: prompt the user to sign up. &quot;select_account&quot; means: prompt the user to select an account. Pass an empty array to use the Kakao default.
        #
        # @return [OAuth2Kakao]
        def update_o_auth2_kakao(
            client_id: nil,
            client_secret: nil,
            enabled: nil,
            prompt: nil
        )
            api_path = '/project/oauth2/kakao'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
                prompt: prompt,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Kakao
            )
        end

        # Update the project OAuth2 Keycloak configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Keycloak OAuth2 app. For example: appwrite-o0000000st-app
        # @param [String] client_secret &#039;Client Secret&#039; of Keycloak OAuth2 app. For example: jdjrJd00000000000000000000HUsaZO
        # @param [String] endpoint Domain of Keycloak instance. For example: keycloak.example.com
        # @param [String] realm_name Keycloak realm name. For example: appwrite-realm
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Keycloak]
        def update_o_auth2_keycloak(
            client_id: nil,
            client_secret: nil,
            endpoint: nil,
            realm_name: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/keycloak'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                endpoint: endpoint,
                realmName: realm_name,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Keycloak
            )
        end

        # Update the project OAuth2 Kick configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Kick OAuth2 app. For example: 01KQ7C00000000000001MFHS32
        # @param [String] client_secret &#039;Client Secret&#039; of Kick OAuth2 app. For example: 34ac5600000000000000000000000000000000000000000000000000e830c8b
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Kick]
        def update_o_auth2_kick(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/kick'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Kick
            )
        end

        # Update the project OAuth2 LINE configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of LINE OAuth2 app. For example: 1650000000
        # @param [String] client_secret &#039;Client Secret&#039; of LINE OAuth2 app. For example: a1b2c3d4e5f600000000000000000000
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Line]
        def update_o_auth2_line(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/line'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Line
            )
        end

        # Update the project OAuth2 Linear configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Linear OAuth2 app. For example: 5e1c0000000000000000000000000000
        # @param [String] client_secret &#039;Client Secret&#039; of Linear OAuth2 app. For example: 9f8e7d6c5b4a00000000000000000000
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Linear]
        def update_o_auth2_linear(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/linear'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Linear
            )
        end

        # Update the project OAuth2 Linkedin configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Linkedin OAuth2 app. For example: 770000000000dv
        # @param [String] primary_client_secret &#039;Primary Client Secret or Secondary Client Secret&#039; of Linkedin OAuth2 app. For example: WPL_AP1.2Bf0000000000000./HtlYw==
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Linkedin]
        def update_o_auth2_linkedin(
            client_id: nil,
            primary_client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/linkedin'

            api_params = {
                clientId: client_id,
                primaryClientSecret: primary_client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Linkedin
            )
        end

        # Update the project OAuth2 Microsoft configuration.
        #
        # @param [String] application_id &#039;Entra ID Application ID, also known as Client ID&#039; of Microsoft OAuth2 app. For example: 00001111-aaaa-2222-bbbb-3333cccc4444
        # @param [String] application_secret &#039;Entra ID Application Secret, also known as Client Secret&#039; of Microsoft OAuth2 app. For example: A1bC2dE3fH4iJ5kL6mN7oP8qR9sT0u
        # @param [String] tenant Microsoft Entra ID tenant identifier. Use &#039;common&#039;, &#039;organizations&#039;, &#039;consumers&#039; or a specific tenant ID. For example: common
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        # @param [Array] prompt Array of Microsoft OAuth2 prompt values. &quot;none&quot; means: don&#039;t display any authentication or consent screens. &quot;login&quot; means: prompt the user to re-authenticate. &quot;consent&quot; means: prompt the user for consent. &quot;select_account&quot; means: prompt the user to select an account. Pass an empty array to use the Microsoft default.
        #
        # @return [OAuth2Microsoft]
        def update_o_auth2_microsoft(
            application_id: nil,
            application_secret: nil,
            tenant: nil,
            enabled: nil,
            prompt: nil
        )
            api_path = '/project/oauth2/microsoft'

            api_params = {
                applicationId: application_id,
                applicationSecret: application_secret,
                tenant: tenant,
                enabled: enabled,
                prompt: prompt,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Microsoft
            )
        end

        # Update the project OAuth2 Naver configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Naver OAuth2 app. For example: jK8pQ0000000000000Zv
        # @param [String] client_secret &#039;Client Secret&#039; of Naver OAuth2 app. For example: 9f42A0000000000c1dEb. Find it under Application &gt; My Applications, on the overview of your app
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Naver]
        def update_o_auth2_naver(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/naver'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Naver
            )
        end

        # Update the project OAuth2 Netlify configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Netlify OAuth2 app. For example: 00000000000000000000000000000000
        # @param [String] client_secret &#039;Client Secret&#039; of Netlify OAuth2 app. For example: 00000000000000000000000000000000
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Netlify]
        def update_o_auth2_netlify(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/netlify'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Netlify
            )
        end

        # Update the project OAuth2 Notion configuration.
        #
        # @param [String] oauth_client_id &#039;OAuth Client ID&#039; of Notion OAuth2 app. For example: 341d8700-0000-0000-0000-000000446ee3
        # @param [String] oauth_client_secret &#039;OAuth Client Secret&#039; of Notion OAuth2 app. For example: secret_dLUr4b000000000000000000000000000000lFHAa9
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Notion]
        def update_o_auth2_notion(
            oauth_client_id: nil,
            oauth_client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/notion'

            api_params = {
                oauthClientId: oauth_client_id,
                oauthClientSecret: oauth_client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Notion
            )
        end

        # Update the project OAuth2 Oidc configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Oidc OAuth2 app. For example: qibI2x0000000000000000000000000006L2YFoG
        # @param [String] client_secret &#039;Client Secret&#039; of Oidc OAuth2 app. For example: Ah68ed000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003qpcHV
        # @param [String] well_known_url OpenID Connect well-known configuration URL. When provided, authorization, token, and user info endpoints can be discovered automatically. For example: https://myoauth.com/.well-known/openid-configuration
        # @param [String] authorization_url OpenID Connect authorization endpoint URL. Required when wellKnownURL is not provided. For example: https://myoauth.com/oauth2/authorize
        # @param [String] token_url OpenID Connect token endpoint URL. Required when wellKnownURL is not provided. For example: https://myoauth.com/oauth2/token
        # @param [String] user_info_url OpenID Connect user info endpoint URL. Required when wellKnownURL is not provided. For example: https://myoauth.com/oauth2/userinfo
        # @param [Array] prompt Array of OpenID Connect prompt values controlling the authentication and consent screens. If &quot;none&quot; is included, it must be the only element. &quot;none&quot; means: don&#039;t display any authentication or consent screens. &quot;login&quot; means: prompt the user to re-authenticate. &quot;consent&quot; means: prompt the user for consent. &quot;select_account&quot; means: prompt the user to select an account.
        # @param [Integer] max_age Maximum authentication age in seconds. When set, the user must have authenticated within this many seconds, otherwise they are prompted to re-authenticate.
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Oidc]
        def update_o_auth2_oidc(
            client_id: nil,
            client_secret: nil,
            well_known_url: nil,
            authorization_url: nil,
            token_url: nil,
            user_info_url: nil,
            prompt: nil,
            max_age: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/oidc'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                wellKnownURL: well_known_url,
                authorizationURL: authorization_url,
                tokenURL: token_url,
                userInfoURL: user_info_url,
                prompt: prompt,
                maxAge: max_age,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Oidc
            )
        end

        # Update the project OAuth2 Okta configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Okta OAuth2 app. For example: 0oa00000000000000698
        # @param [String] client_secret &#039;Client Secret&#039; of Okta OAuth2 app. For example: Kiq0000000000000000000000000000000000000-00000000000H2L5-3SJ-vRV
        # @param [String] domain Okta company domain. Required when enabling the provider. For example: trial-6400025.okta.com. Example of wrong value: trial-6400025-admin.okta.com, or https://trial-6400025.okta.com/
        # @param [String] authorization_server_id Custom Authorization Servers. Optional, can be left empty or unconfigured. For example: aus000000000000000h7z
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        # @param [Array] prompt Array of Okta OAuth2 prompt values. If &quot;none&quot; is included, it must be the only element. &quot;none&quot; means: don&#039;t display any authentication or consent screens. &quot;login&quot; means: prompt the user to re-authenticate. &quot;consent&quot; means: prompt the user for consent. Pass an empty array to use the Okta default.
        #
        # @return [OAuth2Okta]
        def update_o_auth2_okta(
            client_id: nil,
            client_secret: nil,
            domain: nil,
            authorization_server_id: nil,
            enabled: nil,
            prompt: nil
        )
            api_path = '/project/oauth2/okta'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                domain: domain,
                authorizationServerId: authorization_server_id,
                enabled: enabled,
                prompt: prompt,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Okta
            )
        end

        # Update the project OAuth2 Patreon configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Patreon OAuth2 app. For example: 00000000000000000000000000000000
        # @param [String] client_secret &#039;Client Secret&#039; of Patreon OAuth2 app. For example: 00000000000000000000000000000000
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Patreon]
        def update_o_auth2_patreon(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/patreon'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Patreon
            )
        end

        # Update the project OAuth2 Paypal configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Paypal OAuth2 app. For example: AdhIEG7-000000000000-0000000000000000000000000000000-0000000000000000000000-2pyB
        # @param [String] secret_key &#039;Secret Key 1 or Secret Key 2&#039; of Paypal OAuth2 app. For example: EH8KCXtew--000000000000000000000000000000000000000_C-1_5UP_000000000000000CB7KDp
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Paypal]
        def update_o_auth2_paypal(
            client_id: nil,
            secret_key: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/paypal'

            api_params = {
                clientId: client_id,
                secretKey: secret_key,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Paypal
            )
        end

        # Update the project OAuth2 PaypalSandbox configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of PaypalSandbox OAuth2 app. For example: AdhIEG7-000000000000-0000000000000000000000000000000-0000000000000000000000-2pyB
        # @param [String] secret_key &#039;Secret Key 1 or Secret Key 2&#039; of PaypalSandbox OAuth2 app. For example: EH8KCXtew--000000000000000000000000000000000000000_C-1_5UP_000000000000000CB7KDp
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Paypal]
        def update_o_auth2_paypal_sandbox(
            client_id: nil,
            secret_key: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/paypalSandbox'

            api_params = {
                clientId: client_id,
                secretKey: secret_key,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Paypal
            )
        end

        # Update the project OAuth2 Podio configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Podio OAuth2 app. For example: appwrite-o0000000st-app
        # @param [String] client_secret &#039;Client Secret&#039; of Podio OAuth2 app. For example: Rn247T0000000000000000000000000000000000000000000000000000W2zWTN
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Podio]
        def update_o_auth2_podio(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/podio'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Podio
            )
        end

        # Update the project OAuth2 Railway configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Railway OAuth2 app. For example: 00000000000000000000000000000000
        # @param [String] client_secret &#039;Client Secret&#039; of Railway OAuth2 app. For example: 00000000000000000000000000000000
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Railway]
        def update_o_auth2_railway(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/railway'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Railway
            )
        end

        # Update the project OAuth2 Reddit configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Reddit OAuth2 app. For example: aBcD0000000000000000aB
        # @param [String] client_secret &#039;Client Secret&#039; of Reddit OAuth2 app. For example: xYz00000000000000000000000000a
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Reddit]
        def update_o_auth2_reddit(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/reddit'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Reddit
            )
        end

        # Update the project OAuth2 Resend configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Resend OAuth2 app. For example: f47ac10b-58cc-4372-a567-0e02b2c3d479
        # @param [String] client_secret &#039;Client Secret&#039; of Resend OAuth2 app. For example: 9c1e4b00000000000000000000000000000000000000000000000000a72d5f4
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Resend]
        def update_o_auth2_resend(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/resend'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Resend
            )
        end

        # Update the project OAuth2 Roblox configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Roblox OAuth2 app. For example: 1234567890123456789
        # @param [String] client_secret &#039;Client Secret&#039; of Roblox OAuth2 app. For example: RBX-0000000000000000000000000000000000000000000000000000000000000000000000
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Roblox]
        def update_o_auth2_roblox(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/roblox'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Roblox
            )
        end

        # Update the project OAuth2 Salesforce configuration.
        #
        # @param [String] customer_key &#039;Consumer Key&#039; of Salesforce OAuth2 app. For example: 3MVG9I0000000000000000000000000000000000000000000000000000000000000000000000000C5Aejq
        # @param [String] customer_secret &#039;Consumer Secret&#039; of Salesforce OAuth2 app. For example: 3w000000000000e2
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        # @param [Array] prompt Array of Salesforce OAuth2 prompt values. &quot;login&quot; means: prompt the user to re-authenticate. &quot;consent&quot; means: prompt the user for consent. Pass an empty array to use the Salesforce default.
        #
        # @return [OAuth2Salesforce]
        def update_o_auth2_salesforce(
            customer_key: nil,
            customer_secret: nil,
            enabled: nil,
            prompt: nil
        )
            api_path = '/project/oauth2/salesforce'

            api_params = {
                customerKey: customer_key,
                customerSecret: customer_secret,
                enabled: enabled,
                prompt: prompt,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Salesforce
            )
        end

        # Update the project OAuth2 Slack configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Slack OAuth2 app. For example: 23000000089.15000000000023
        # @param [String] client_secret &#039;Client Secret&#039; of Slack OAuth2 app. For example: 81656000000000000000000000f3d2fd
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Slack]
        def update_o_auth2_slack(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/slack'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Slack
            )
        end

        # Update the project OAuth2 Spotify configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Spotify OAuth2 app. For example: 6ec271000000000000000000009beace
        # @param [String] client_secret &#039;Client Secret&#039; of Spotify OAuth2 app. For example: db068a000000000000000000008b5b9f
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Spotify]
        def update_o_auth2_spotify(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/spotify'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Spotify
            )
        end

        # Update the project OAuth2 Strava configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Strava OAuth2 app. For example: 00000000000000000000000000000000
        # @param [String] client_secret &#039;Client Secret&#039; of Strava OAuth2 app. For example: 00000000000000000000000000000000
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Strava]
        def update_o_auth2_strava(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/strava'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Strava
            )
        end

        # Update the project OAuth2 Stripe configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Stripe OAuth2 app. For example: ca_UKibXX0000000000000000000006byvR
        # @param [String] api_secret_key &#039;API Secret Key&#039; of Stripe OAuth2 app. For example: sk_51SfOd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000QGWYfp
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Stripe]
        def update_o_auth2_stripe(
            client_id: nil,
            api_secret_key: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/stripe'

            api_params = {
                clientId: client_id,
                apiSecretKey: api_secret_key,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Stripe
            )
        end

        # Update the project OAuth2 Supabase configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Supabase OAuth2 app. For example: 00000000-0000-0000-0000-000000000000
        # @param [String] client_secret &#039;Client Secret&#039; of Supabase OAuth2 app. For example: 00000000000000000000000000000000
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Supabase]
        def update_o_auth2_supabase(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/supabase'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Supabase
            )
        end

        # Update the project OAuth2 TikTok configuration.
        #
        # @param [String] client_id &#039;Client key&#039; of TikTok OAuth2 app. For example: awz000000000tyw0
        # @param [String] client_secret &#039;Client secret&#039; of TikTok OAuth2 app. For example: 6wXewM00000000000000000000yXnite
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2TikTok]
        def update_o_auth2_tik_tok(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/tiktok'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2TikTok
            )
        end

        # Update the project OAuth2 Tradeshift configuration.
        #
        # @param [String] oauth2_client_id &#039;OAuth2 Client ID&#039; of Tradeshift OAuth2 app. For example: appwrite-tes00000.0000000000est-app
        # @param [String] oauth2_client_secret &#039;OAuth2 Client Secret&#039; of Tradeshift OAuth2 app. For example: 7cb52700-0000-0000-0000-000000ca5b83
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Tradeshift]
        def update_o_auth2_tradeshift(
            oauth2_client_id: nil,
            oauth2_client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/tradeshift'

            api_params = {
                oauth2ClientId: oauth2_client_id,
                oauth2ClientSecret: oauth2_client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Tradeshift
            )
        end

        # Update the project OAuth2 Tradeshift Sandbox configuration.
        #
        # @param [String] oauth2_client_id &#039;OAuth2 Client ID&#039; of Tradeshift Sandbox OAuth2 app. For example: appwrite-tes00000.0000000000est-app
        # @param [String] oauth2_client_secret &#039;OAuth2 Client Secret&#039; of Tradeshift Sandbox OAuth2 app. For example: 7cb52700-0000-0000-0000-000000ca5b83
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Tradeshift]
        def update_o_auth2_tradeshift_sandbox(
            oauth2_client_id: nil,
            oauth2_client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/tradeshiftBox'

            api_params = {
                oauth2ClientId: oauth2_client_id,
                oauth2ClientSecret: oauth2_client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Tradeshift
            )
        end

        # Update the project OAuth2 Twitch configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Twitch OAuth2 app. For example: vvi0in000000000000000000ikmt9p
        # @param [String] client_secret &#039;Client Secret&#039; of Twitch OAuth2 app. For example: pmapue000000000000000000zylw3v
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Twitch]
        def update_o_auth2_twitch(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/twitch'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Twitch
            )
        end

        # Update the project OAuth2 Vercel configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Vercel OAuth2 app. For example: cl_0000000000000000000000000000000
        # @param [String] client_secret &#039;Client Secret&#039; of Vercel OAuth2 app. For example: vc_0000000000000000000000000000000000000000000000
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Vercel]
        def update_o_auth2_vercel(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/vercel'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Vercel
            )
        end

        # Update the project OAuth2 Vipps MobilePay configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Vipps MobilePay OAuth2 app. For example: 9a3a4b3e-0000-0000-0000-0f1a6d1c3b2e
        # @param [String] client_secret &#039;Client Secret&#039; of Vipps MobilePay OAuth2 app. For example: Ay1jb000000000000000000000000000000Vx3k
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Vipps]
        def update_o_auth2_vipps(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/vipps'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Vipps
            )
        end

        # Update the project OAuth2 Vipps MobilePay Sandbox configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Vipps MobilePay Sandbox OAuth2 app. For example: 9a3a4b3e-0000-0000-0000-0f1a6d1c3b2e
        # @param [String] client_secret &#039;Client Secret&#039; of Vipps MobilePay Sandbox OAuth2 app. For example: Ay1jb000000000000000000000000000000Vx3k
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Vipps]
        def update_o_auth2_vipps_sandbox(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/vippsSandbox'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Vipps
            )
        end

        # Update the project OAuth2 VK configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of VK OAuth2 app. For example: 00000000000000000000000000000000
        # @param [String] client_secret &#039;Client Secret&#039; of VK OAuth2 app. For example: 00000000000000000000000000000000
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2VK]
        def update_o_auth2_vk(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/vk'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2VK
            )
        end

        # Update the project OAuth2 Webflow configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Webflow OAuth2 app. For example: 8bb20000000000000000000000000000000000000000000000000000000040dd
        # @param [String] client_secret &#039;Client Secret&#039; of Webflow OAuth2 app. For example: 59bf00000000000000000000000000000000000000000000000000000000fe59
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Webflow]
        def update_o_auth2_webflow(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/webflow'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Webflow
            )
        end

        # Update the project OAuth2 WordPress configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of WordPress OAuth2 app. For example: 130005
        # @param [String] client_secret &#039;Client Secret&#039; of WordPress OAuth2 app. For example: PlBfJS0000000000000000000000000000000000000000000000000000EdUZJk
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2WordPress]
        def update_o_auth2_word_press(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/wordpress'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2WordPress
            )
        end

        # Update the project OAuth2 WorkOS configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of WorkOS OAuth2 app. For example: client_01H0000000000000000000000
        # @param [String] client_secret &#039;Client Secret&#039; of WorkOS OAuth2 app. For example: wos0000000000000000000000000000000000000000000000000000000000000
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2WorkOS]
        def update_o_auth2_work_os(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/workos'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2WorkOS
            )
        end

        # Update the project OAuth2 X configuration.
        #
        # @param [String] customer_key &#039;Customer Key&#039; of X OAuth2 app. For example: slzZV0000000000000NFLaWT
        # @param [String] secret_key &#039;Secret Key&#039; of X OAuth2 app. For example: tkEPkp00000000000000000000000000000000000000FTxbI9
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2X]
        def update_o_auth2_x(
            customer_key: nil,
            secret_key: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/x'

            api_params = {
                customerKey: customer_key,
                secretKey: secret_key,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2X
            )
        end

        # Update the project OAuth2 Yahoo configuration.
        #
        # @param [String] client_id &#039;Client ID, also known as Customer Key&#039; of Yahoo OAuth2 app. For example: dj0yJm000000000000000000000000000000000000000000000000000000000000000000000000000000000000Z4PWRm
        # @param [String] client_secret &#039;Client Secret, also known as Customer Secret&#039; of Yahoo OAuth2 app. For example: cf978f0000000000000000000000000000c5e2e9
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Yahoo]
        def update_o_auth2_yahoo(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/yahoo'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Yahoo
            )
        end

        # Update the project OAuth2 Yandex configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Yandex OAuth2 app. For example: 6a8a6a0000000000000000000091483c
        # @param [String] client_secret &#039;Client Secret&#039; of Yandex OAuth2 app. For example: bbf98500000000000000000000c75a63
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Yandex]
        def update_o_auth2_yandex(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/yandex'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Yandex
            )
        end

        # Update the project OAuth2 Zoho configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Zoho OAuth2 app. For example: 1000.83C178000000000000000000RPNX0B
        # @param [String] client_secret &#039;Client Secret&#039; of Zoho OAuth2 app. For example: fb5cac000000000000000000000000000000a68f6e
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        # @param [Array] prompt Array of Zoho OAuth2 prompt values. &quot;consent&quot; means: prompt the user for consent. Pass an empty array to use the Zoho default.
        #
        # @return [OAuth2Zoho]
        def update_o_auth2_zoho(
            client_id: nil,
            client_secret: nil,
            enabled: nil,
            prompt: nil
        )
            api_path = '/project/oauth2/zoho'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
                prompt: prompt,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Zoho
            )
        end

        # Update the project OAuth2 Zoom configuration.
        #
        # @param [String] client_id &#039;Client ID&#039; of Zoom OAuth2 app. For example: QMAC00000000000000w0AQ
        # @param [String] client_secret &#039;Client Secret&#039; of Zoom OAuth2 app. For example: GAWsG4000000000000000000007U01ON
        # @param [] enabled OAuth2 sign-in method status. Set to true to enable new session creation. Setting to true will trigger end-to-end credentials validation, and will throw if the credentials are invalid.
        #
        # @return [OAuth2Zoom]
        def update_o_auth2_zoom(
            client_id: nil,
            client_secret: nil,
            enabled: nil
        )
            api_path = '/project/oauth2/zoom'

            api_params = {
                clientId: client_id,
                clientSecret: client_secret,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::OAuth2Zoom
            )
        end

        # Get a single OAuth2 provider configuration. Credential fields (client
        # secret, p8 file, key/team IDs) are write-only and always returned empty.
        #
        # @param [ProjectOAuthProviderId] provider_id OAuth2 provider key. For example: github, google, apple.
        #
        # @return [OAuth2Github, OAuth2Discord, OAuth2Figma, OAuth2Dropbox, OAuth2Dailymotion, OAuth2Bitbucket, OAuth2Bitly, OAuth2Box, OAuth2Autodesk, OAuth2Google, OAuth2Zoom, OAuth2Zoho, OAuth2Yandex, OAuth2X, OAuth2WordPress, OAuth2Webflow, OAuth2Twitch, OAuth2Stripe, OAuth2Spotify, OAuth2Slack, OAuth2Podio, OAuth2Notion, OAuth2Salesforce, OAuth2Yahoo, OAuth2HuggingFace, OAuth2Instagram, OAuth2Patreon, OAuth2Strava, OAuth2VK, OAuth2Netlify, OAuth2Clerk, OAuth2Supabase, OAuth2Railway, OAuth2Reddit, OAuth2Vercel, OAuth2Atlassian, OAuth2Line, OAuth2Linear, OAuth2Roblox, OAuth2WorkOS, OAuth2Resend, OAuth2Bird, OAuth2Cloudflare, OAuth2Linkedin, OAuth2Disqus, OAuth2Amazon, OAuth2Etsy, OAuth2Facebook, OAuth2Tradeshift, OAuth2Paypal, OAuth2Gitlab, OAuth2Authentik, OAuth2Auth0, OAuth2FusionAuth, OAuth2Keycloak, OAuth2Oidc, OAuth2Apple, OAuth2Okta, OAuth2Kick, OAuth2Microsoft, OAuth2TikTok, OAuth2Kakao, OAuth2Naver, OAuth2Vipps]
        def get_o_auth2_provider(
            provider_id:
        )
            if provider_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "providerId"')
            end

            api_path = '/project/oauth2/{providerId}'
                .gsub('{providerId}', @client.encode_path(provider_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            response = @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )

            unless response.is_a?(Hash)
                raise Exception, "Expected object response when hydrating a response model"
            end

            if response['$id'] == 'github'

                return Models::OAuth2Github.from(map: response)
            end

            if response['$id'] == 'discord'

                return Models::OAuth2Discord.from(map: response)
            end

            if response['$id'] == 'figma'

                return Models::OAuth2Figma.from(map: response)
            end

            if response['$id'] == 'dropbox'

                return Models::OAuth2Dropbox.from(map: response)
            end

            if response['$id'] == 'dailymotion'

                return Models::OAuth2Dailymotion.from(map: response)
            end

            if response['$id'] == 'bitbucket'

                return Models::OAuth2Bitbucket.from(map: response)
            end

            if response['$id'] == 'bitly'

                return Models::OAuth2Bitly.from(map: response)
            end

            if response['$id'] == 'box'

                return Models::OAuth2Box.from(map: response)
            end

            if response['$id'] == 'autodesk'

                return Models::OAuth2Autodesk.from(map: response)
            end

            if response['$id'] == 'google'

                return Models::OAuth2Google.from(map: response)
            end

            if response['$id'] == 'zoom'

                return Models::OAuth2Zoom.from(map: response)
            end

            if response['$id'] == 'zoho'

                return Models::OAuth2Zoho.from(map: response)
            end

            if response['$id'] == 'yandex'

                return Models::OAuth2Yandex.from(map: response)
            end

            if response['$id'] == 'x'

                return Models::OAuth2X.from(map: response)
            end

            if response['$id'] == 'wordpress'

                return Models::OAuth2WordPress.from(map: response)
            end

            if response['$id'] == 'webflow'

                return Models::OAuth2Webflow.from(map: response)
            end

            if response['$id'] == 'twitch'

                return Models::OAuth2Twitch.from(map: response)
            end

            if response['$id'] == 'stripe'

                return Models::OAuth2Stripe.from(map: response)
            end

            if response['$id'] == 'spotify'

                return Models::OAuth2Spotify.from(map: response)
            end

            if response['$id'] == 'slack'

                return Models::OAuth2Slack.from(map: response)
            end

            if response['$id'] == 'podio'

                return Models::OAuth2Podio.from(map: response)
            end

            if response['$id'] == 'notion'

                return Models::OAuth2Notion.from(map: response)
            end

            if response['$id'] == 'salesforce'

                return Models::OAuth2Salesforce.from(map: response)
            end

            if response['$id'] == 'yahoo'

                return Models::OAuth2Yahoo.from(map: response)
            end

            if response['$id'] == 'huggingface'

                return Models::OAuth2HuggingFace.from(map: response)
            end

            if response['$id'] == 'instagram'

                return Models::OAuth2Instagram.from(map: response)
            end

            if response['$id'] == 'patreon'

                return Models::OAuth2Patreon.from(map: response)
            end

            if response['$id'] == 'strava'

                return Models::OAuth2Strava.from(map: response)
            end

            if response['$id'] == 'vk'

                return Models::OAuth2VK.from(map: response)
            end

            if response['$id'] == 'netlify'

                return Models::OAuth2Netlify.from(map: response)
            end

            if response['$id'] == 'clerk'

                return Models::OAuth2Clerk.from(map: response)
            end

            if response['$id'] == 'supabase'

                return Models::OAuth2Supabase.from(map: response)
            end

            if response['$id'] == 'railway'

                return Models::OAuth2Railway.from(map: response)
            end

            if response['$id'] == 'reddit'

                return Models::OAuth2Reddit.from(map: response)
            end

            if response['$id'] == 'vercel'

                return Models::OAuth2Vercel.from(map: response)
            end

            if response['$id'] == 'atlassian'

                return Models::OAuth2Atlassian.from(map: response)
            end

            if response['$id'] == 'line'

                return Models::OAuth2Line.from(map: response)
            end

            if response['$id'] == 'linear'

                return Models::OAuth2Linear.from(map: response)
            end

            if response['$id'] == 'roblox'

                return Models::OAuth2Roblox.from(map: response)
            end

            if response['$id'] == 'workos'

                return Models::OAuth2WorkOS.from(map: response)
            end

            if response['$id'] == 'resend'

                return Models::OAuth2Resend.from(map: response)
            end

            if response['$id'] == 'bird'

                return Models::OAuth2Bird.from(map: response)
            end

            if response['$id'] == 'cloudflare'

                return Models::OAuth2Cloudflare.from(map: response)
            end

            if response['$id'] == 'linkedin'

                return Models::OAuth2Linkedin.from(map: response)
            end

            if response['$id'] == 'disqus'

                return Models::OAuth2Disqus.from(map: response)
            end

            if response['$id'] == 'amazon'

                return Models::OAuth2Amazon.from(map: response)
            end

            if response['$id'] == 'etsy'

                return Models::OAuth2Etsy.from(map: response)
            end

            if response['$id'] == 'facebook'

                return Models::OAuth2Facebook.from(map: response)
            end

            if response['$id'] == 'tradeshift'

                return Models::OAuth2Tradeshift.from(map: response)
            end

            if response['$id'] == 'tradeshiftBox'

                return Models::OAuth2Tradeshift.from(map: response)
            end

            if response['$id'] == 'paypal'

                return Models::OAuth2Paypal.from(map: response)
            end

            if response['$id'] == 'paypalSandbox'

                return Models::OAuth2Paypal.from(map: response)
            end

            if response['$id'] == 'gitlab'

                return Models::OAuth2Gitlab.from(map: response)
            end

            if response['$id'] == 'authentik'

                return Models::OAuth2Authentik.from(map: response)
            end

            if response['$id'] == 'auth0'

                return Models::OAuth2Auth0.from(map: response)
            end

            if response['$id'] == 'fusionauth'

                return Models::OAuth2FusionAuth.from(map: response)
            end

            if response['$id'] == 'keycloak'

                return Models::OAuth2Keycloak.from(map: response)
            end

            if response['$id'] == 'oidc'

                return Models::OAuth2Oidc.from(map: response)
            end

            if response['$id'] == 'apple'

                return Models::OAuth2Apple.from(map: response)
            end

            if response['$id'] == 'okta'

                return Models::OAuth2Okta.from(map: response)
            end

            if response['$id'] == 'kick'

                return Models::OAuth2Kick.from(map: response)
            end

            if response['$id'] == 'microsoft'

                return Models::OAuth2Microsoft.from(map: response)
            end

            if response['$id'] == 'tiktok'

                return Models::OAuth2TikTok.from(map: response)
            end

            if response['$id'] == 'kakao'

                return Models::OAuth2Kakao.from(map: response)
            end

            if response['$id'] == 'naver'

                return Models::OAuth2Naver.from(map: response)
            end

            if response['$id'] == 'vipps'

                return Models::OAuth2Vipps.from(map: response)
            end

            if response['$id'] == 'vippsSandbox'

                return Models::OAuth2Vipps.from(map: response)
            end

            raise Exception, "Unable to match response to any expected response model"
        end

        # Delete all passwords in the project, forcing every user to reset their
        # password. Any password set before this request stops working for email and
        # password sign-in immediately: signing in returns a
        # `user_password_reset_required` error until the user sets a new password
        # through password recovery, or until a new password is set for them with the
        # Users API. Existing sessions are not affected; call the delete sessions
        # endpoint to sign users out as well. Users without a password and API keys
        # are not affected by this action.
        #
        #
        # @return []
        def delete_passwords()
            api_path = '/project/passwords'

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'DELETE',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # List the platforms and their configurations for the current project. A
        # platform ID missing from this list may still be in use by another project.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: type, name, hostname, bundleIdentifier, applicationId, packageIdentifierName, packageName
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [PlatformList]
        def list_platforms(
            queries: nil,
            total: nil
        )
            api_path = '/project/platforms'

            api_params = {
                queries: queries,
                total: total,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::PlatformList
            )
        end

        # Create a new Android platform for your project. Use this endpoint to
        # register a new Android platform where your users will run your application
        # which will interact with the Appwrite API.
        #
        # @param [String] platform_id Platform ID. Custom IDs must be unique across projects on the same Appwrite instance. To generate an ID, use `ID.unique()` in an SDK or pass `unique()` in a REST request. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] name Platform name. Max length: 128 chars.
        # @param [String] application_id Android application ID. Max length: 256 chars.
        # @param [Array] fingerprints SHA-256 fingerprints of the certificates your app is signed with, such as &quot;14:6D:E9:...:2B:6A&quot;. Passkeys created in the app are accepted when its signature matches one. Find them under App signing in Play Console, or with `./gradlew signingReport`.
        #
        # @return [PlatformAndroid]
        def create_android_platform(
            platform_id:,
            name:,
            application_id:,
            fingerprints: nil
        )
            if platform_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "platformId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if application_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "applicationId"')
            end

            api_path = '/project/platforms/android'

            api_params = {
                platformId: platform_id,
                name: name,
                applicationId: application_id,
                fingerprints: fingerprints,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::PlatformAndroid
            )
        end

        # Update an Android platform by its unique ID. Use this endpoint to update
        # the platform&#039;s name, application ID or signing certificate fingerprints.
        #
        # @param [String] platform_id Platform ID.
        # @param [String] name Platform name. Max length: 128 chars.
        # @param [String] application_id Android application ID. Max length: 256 chars.
        # @param [Array] fingerprints SHA-256 fingerprints of the certificates your app is signed with, such as &quot;14:6D:E9:...:2B:6A&quot;. Passkeys created in the app are accepted when its signature matches one. Find them under App signing in Play Console, or with `./gradlew signingReport`. Omit to keep the current list, or pass an empty array to clear it.
        #
        # @return [PlatformAndroid]
        def update_android_platform(
            platform_id:,
            name:,
            application_id:,
            fingerprints: nil
        )
            if platform_id.nil? || platform_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "platformId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if application_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "applicationId"')
            end

            api_path = '/project/platforms/android/{platformId}'
                .gsub('{platformId}', @client.encode_path(platform_id))

            api_params = {
                name: name,
                applicationId: application_id,
                fingerprints: fingerprints,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PUT',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::PlatformAndroid
            )
        end

        # Create a new Apple platform for your project. Use this endpoint to register
        # a new Apple platform where your users will run your application which will
        # interact with the Appwrite API.
        #
        # @param [String] platform_id Platform ID. Custom IDs must be unique across projects on the same Appwrite instance. To generate an ID, use `ID.unique()` in an SDK or pass `unique()` in a REST request. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] name Platform name. Max length: 128 chars.
        # @param [String] bundle_identifier Apple bundle identifier. Max length: 256 chars.
        #
        # @return [PlatformApple]
        def create_apple_platform(
            platform_id:,
            name:,
            bundle_identifier:
        )
            if platform_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "platformId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if bundle_identifier.nil?
                raise Appwrite::Exception.new('Missing required parameter: "bundleIdentifier"')
            end

            api_path = '/project/platforms/apple'

            api_params = {
                platformId: platform_id,
                name: name,
                bundleIdentifier: bundle_identifier,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::PlatformApple
            )
        end

        # Update an Apple platform by its unique ID. Use this endpoint to update the
        # platform&#039;s name or bundle identifier.
        #
        # @param [String] platform_id Platform ID.
        # @param [String] name Platform name. Max length: 128 chars.
        # @param [String] bundle_identifier Apple bundle identifier. Max length: 256 chars.
        #
        # @return [PlatformApple]
        def update_apple_platform(
            platform_id:,
            name:,
            bundle_identifier:
        )
            if platform_id.nil? || platform_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "platformId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if bundle_identifier.nil?
                raise Appwrite::Exception.new('Missing required parameter: "bundleIdentifier"')
            end

            api_path = '/project/platforms/apple/{platformId}'
                .gsub('{platformId}', @client.encode_path(platform_id))

            api_params = {
                name: name,
                bundleIdentifier: bundle_identifier,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PUT',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::PlatformApple
            )
        end

        # Create a new Linux platform for your project. Use this endpoint to register
        # a new Linux platform where your users will run your application which will
        # interact with the Appwrite API.
        #
        # @param [String] platform_id Platform ID. Custom IDs must be unique across projects on the same Appwrite instance. To generate an ID, use `ID.unique()` in an SDK or pass `unique()` in a REST request. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] name Platform name. Max length: 128 chars.
        # @param [String] package_name Linux package name. Max length: 256 chars.
        #
        # @return [PlatformLinux]
        def create_linux_platform(
            platform_id:,
            name:,
            package_name:
        )
            if platform_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "platformId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if package_name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "packageName"')
            end

            api_path = '/project/platforms/linux'

            api_params = {
                platformId: platform_id,
                name: name,
                packageName: package_name,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::PlatformLinux
            )
        end

        # Update a Linux platform by its unique ID. Use this endpoint to update the
        # platform&#039;s name or package name.
        #
        # @param [String] platform_id Platform ID.
        # @param [String] name Platform name. Max length: 128 chars.
        # @param [String] package_name Linux package name. Max length: 256 chars.
        #
        # @return [PlatformLinux]
        def update_linux_platform(
            platform_id:,
            name:,
            package_name:
        )
            if platform_id.nil? || platform_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "platformId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if package_name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "packageName"')
            end

            api_path = '/project/platforms/linux/{platformId}'
                .gsub('{platformId}', @client.encode_path(platform_id))

            api_params = {
                name: name,
                packageName: package_name,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PUT',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::PlatformLinux
            )
        end

        # Create a new web platform for your project. Use this endpoint to register a
        # new platform where your users will run your application which will interact
        # with the Appwrite API.
        #
        # @param [String] platform_id Platform ID. Custom IDs must be unique across projects on the same Appwrite instance. To generate an ID, use `ID.unique()` in an SDK or pass `unique()` in a REST request. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] name Platform name. Max length: 128 chars.
        # @param [String] hostname Platform web hostname. Max length: 256 chars.
        #
        # @return [PlatformWeb]
        def create_web_platform(
            platform_id:,
            name:,
            hostname:
        )
            if platform_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "platformId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if hostname.nil?
                raise Appwrite::Exception.new('Missing required parameter: "hostname"')
            end

            api_path = '/project/platforms/web'

            api_params = {
                platformId: platform_id,
                name: name,
                hostname: hostname,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::PlatformWeb
            )
        end

        # Update a web platform by its unique ID. Use this endpoint to update the
        # platform&#039;s name or hostname.
        #
        # @param [String] platform_id Platform ID.
        # @param [String] name Platform name. Max length: 128 chars.
        # @param [String] hostname Platform web hostname. Max length: 256 chars.
        #
        # @return [PlatformWeb]
        def update_web_platform(
            platform_id:,
            name:,
            hostname:
        )
            if platform_id.nil? || platform_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "platformId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if hostname.nil?
                raise Appwrite::Exception.new('Missing required parameter: "hostname"')
            end

            api_path = '/project/platforms/web/{platformId}'
                .gsub('{platformId}', @client.encode_path(platform_id))

            api_params = {
                name: name,
                hostname: hostname,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PUT',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::PlatformWeb
            )
        end

        # Create a new Windows platform for your project. Use this endpoint to
        # register a new Windows platform where your users will run your application
        # which will interact with the Appwrite API.
        #
        # @param [String] platform_id Platform ID. Custom IDs must be unique across projects on the same Appwrite instance. To generate an ID, use `ID.unique()` in an SDK or pass `unique()` in a REST request. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] name Platform name. Max length: 128 chars.
        # @param [String] package_identifier_name Windows package identifier name. Max length: 256 chars.
        #
        # @return [PlatformWindows]
        def create_windows_platform(
            platform_id:,
            name:,
            package_identifier_name:
        )
            if platform_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "platformId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if package_identifier_name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "packageIdentifierName"')
            end

            api_path = '/project/platforms/windows'

            api_params = {
                platformId: platform_id,
                name: name,
                packageIdentifierName: package_identifier_name,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::PlatformWindows
            )
        end

        # Update a Windows platform by its unique ID. Use this endpoint to update the
        # platform&#039;s name or package identifier name.
        #
        # @param [String] platform_id Platform ID.
        # @param [String] name Platform name. Max length: 128 chars.
        # @param [String] package_identifier_name Windows package identifier name. Max length: 256 chars.
        #
        # @return [PlatformWindows]
        def update_windows_platform(
            platform_id:,
            name:,
            package_identifier_name:
        )
            if platform_id.nil? || platform_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "platformId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if package_identifier_name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "packageIdentifierName"')
            end

            api_path = '/project/platforms/windows/{platformId}'
                .gsub('{platformId}', @client.encode_path(platform_id))

            api_params = {
                name: name,
                packageIdentifierName: package_identifier_name,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PUT',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::PlatformWindows
            )
        end

        # Get a platform by its unique ID. This endpoint returns the platform&#039;s
        # details, including its name, type, and key configurations.
        #
        # @param [String] platform_id Platform ID.
        #
        # @return [PlatformWeb, PlatformApple, PlatformAndroid, PlatformWindows, PlatformLinux]
        def get_platform(
            platform_id:
        )
            if platform_id.nil? || platform_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "platformId"')
            end

            api_path = '/project/platforms/{platformId}'
                .gsub('{platformId}', @client.encode_path(platform_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            response = @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )

            unless response.is_a?(Hash)
                raise Exception, "Expected object response when hydrating a response model"
            end

            if response['type'] == 'web'

                return Models::PlatformWeb.from(map: response)
            end

            if response['type'] == 'apple'

                return Models::PlatformApple.from(map: response)
            end

            if response['type'] == 'android'

                return Models::PlatformAndroid.from(map: response)
            end

            if response['type'] == 'windows'

                return Models::PlatformWindows.from(map: response)
            end

            if response['type'] == 'linux'

                return Models::PlatformLinux.from(map: response)
            end

            raise Exception, "Unable to match response to any expected response model"
        end

        # Delete a platform by its unique ID. This endpoint removes the platform and
        # all its configurations from the project.
        #
        # @param [String] platform_id Platform ID.
        #
        # @return []
        def delete_platform(
            platform_id:
        )
            if platform_id.nil? || platform_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "platformId"')
            end

            api_path = '/project/platforms/{platformId}'
                .gsub('{platformId}', @client.encode_path(platform_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'DELETE',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # Get a list of all project policies and their current configuration.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: $id
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [PolicyList]
        def list_policies(
            queries: nil,
            total: nil
        )
            api_path = '/project/policies'

            api_params = {
                queries: queries,
                total: total,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::PolicyList
            )
        end

        # Update whether account devices are enabled for the project. When enabled, a
        # browser can create an account device that holds multiple sessions and
        # switch between them. When disabled, account devices can no longer be
        # created, so each browser is limited to a single active session.
        #
        # @param [] enabled Set to true to allow account devices, or false to disable them for this project.
        #
        # @return [Project]
        def update_account_devices_policy(
            enabled:
        )
            if enabled.nil?
                raise Appwrite::Exception.new('Missing required parameter: "enabled"')
            end

            api_path = '/project/policies/account-devices'

            api_params = {
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Configures if aliased emails such as subaddresses and emails with suffixes
        # are denied during new users sign-ups and email updates.
        #
        # @param [] enabled Set whether or not to block aliased emails during signup and email updates.
        #
        # @return [Project]
        def update_deny_aliased_email_policy(
            enabled:
        )
            if enabled.nil?
                raise Appwrite::Exception.new('Missing required parameter: "enabled"')
            end

            api_path = '/project/policies/deny-aliased-email'

            api_params = {
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Configures if only corporate email addresses (non-free and non-disposable
        # domains) are allowed during new user sign-ups and email updates.
        #
        # @param [] enabled Set whether or not to restrict sign-ups and email updates to corporate email addresses only.
        #
        # @return [Project]
        def update_deny_corporate_email_policy(
            enabled:
        )
            if enabled.nil?
                raise Appwrite::Exception.new('Missing required parameter: "enabled"')
            end

            api_path = '/project/policies/deny-corporate-email'

            api_params = {
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Configures if disposable emails from known temporary domains are denied
        # during new users sign-ups and email updates.
        #
        # @param [] enabled Set whether or not to block disposable email addresses during signup and email updates.
        #
        # @return [Project]
        def update_deny_disposable_email_policy(
            enabled:
        )
            if enabled.nil?
                raise Appwrite::Exception.new('Missing required parameter: "enabled"')
            end

            api_path = '/project/policies/deny-disposable-email'

            api_params = {
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Configures if emails from free providers such as Gmail or Yahoo are denied
        # during new users sign-ups and email updates.
        #
        # @param [] enabled Set whether or not to block free email addresses during signup and email updates.
        #
        # @return [Project]
        def update_deny_free_email_policy(
            enabled:
        )
            if enabled.nil?
                raise Appwrite::Exception.new('Missing required parameter: "enabled"')
            end

            api_path = '/project/policies/deny-free-email'

            api_params = {
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Configures if guests, connections without a signed-in user, may subscribe
        # to realtime channels. When enabled, a guest can still connect and sign in
        # over the connection, but cannot subscribe until it does.
        #
        # @param [] enabled Set whether or not to stop guests from subscribing to realtime channels.
        #
        # @return [Project]
        def update_deny_realtime_guests_policy(
            enabled:
        )
            if enabled.nil?
                raise Appwrite::Exception.new('Missing required parameter: "enabled"')
            end

            api_path = '/project/policies/deny-realtime-guests'

            api_params = {
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Updating this policy allows you to control if team members can see other
        # members information. When enabled, all team members can see ID, name,
        # email, phone number, and MFA status of other members..
        #
        # @param [] user_id Set to true if you want make user ID visible to all team members, or false to hide it.
        # @param [] user_email Set to true if you want make user email visible to all team members, or false to hide it.
        # @param [] user_phone Set to true if you want make user phone number visible to all team members, or false to hide it.
        # @param [] user_name Set to true if you want make user name visible to all team members, or false to hide it.
        # @param [] user_mfa Set to true if you want make user MFA status visible to all team members, or false to hide it.
        # @param [] user_accessed_at Set to true if you want make user last access time visible to all team members, or false to hide it.
        #
        # @return [Project]
        def update_membership_privacy_policy(
            user_id: nil,
            user_email: nil,
            user_phone: nil,
            user_name: nil,
            user_mfa: nil,
            user_accessed_at: nil
        )
            api_path = '/project/policies/membership-privacy'

            api_params = {
                userId: user_id,
                userEmail: user_email,
                userPhone: user_phone,
                userName: user_name,
                userMFA: user_mfa,
                userAccessedAt: user_accessed_at,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Updating this policy allows you to control which factors users can use to
        # complete an MFA challenge. Disabled factors cannot be used to create a
        # challenge and are reported as unavailable when listing factors. The custom
        # factor is disabled by default; enable it to deliver challenge codes through
        # your own channel. Recovery codes always remain available as a fallback.
        #
        # @param [] totp Set to true to allow TOTP to complete an MFA challenge, or false to disable it.
        # @param [] email Set to true to allow email to complete an MFA challenge, or false to disable it.
        # @param [] phone Set to true to allow phone (SMS) to complete an MFA challenge, or false to disable it.
        # @param [] custom Set to true to allow the custom factor to complete an MFA challenge, or false to disable it.
        #
        # @return [Project]
        def update_mfa_factors_policy(
            totp: nil,
            email: nil,
            phone: nil,
            custom: nil
        )
            api_path = '/project/policies/mfa-factors'

            api_params = {
                totp: totp,
                email: email,
                phone: phone,
                custom: custom,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Set the relying party ID passkeys are bound to: the domain of your
        # application. Passkeys work on the project&#039;s web platforms on that domain or
        # its subdomains, and on the domain itself for Apple apps. A localhost web
        # platform enables passkeys for local development without a relying party ID.
        # The relying party ID cannot change while users have passkeys, and any
        # change invalidates ceremonies in progress.
        #
        # @param [String] rp_id Relying party ID: the domain of your application, such as `example.com`. Use `localhost` for local development, or an empty string to unset it.
        #
        # @return [Project]
        def update_passkey_policy(
            rp_id:
        )
            if rp_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "rpId"')
            end

            api_path = '/project/policies/passkey'

            api_params = {
                rpId: rp_id,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Updating this policy allows you to control if new passwords are checked
        # against most common passwords dictionary. When enabled, and user changes
        # their password, password must not be contained in the dictionary.
        #
        # Custom denyList entries use case-sensitive equality and apply only while
        # this policy is enabled. Omit denyList or pass null to preserve it, pass an
        # array to replace it, or pass [] to clear it. Entries are stored without
        # trimming or deduplication. Existing passwords remain valid for sign-in and
        # password confirmation. The combined serialized project authentication
        # configuration must fit within 16,384 characters, even when each list meets
        # its entry limits.
        #
        # @param [] enabled Toggle password dictionary policy. Set to true if you want password change to block passwords in the dictionary, or false to allow them. When changing this policy, existing passwords remain valid.
        # @param [Array] deny_list Custom blocked values using case-sensitive equality. Up to 100 entries of 1 to 256 characters. Omit or pass null to preserve, an array to replace, or [] to clear. Combined authentication settings must fit within 16,384 characters.
        #
        # @return [Project]
        def update_password_dictionary_policy(
            enabled:,
            deny_list: nil
        )
            if enabled.nil?
                raise Appwrite::Exception.new('Missing required parameter: "enabled"')
            end

            api_path = '/project/policies/password-dictionary'

            api_params = {
                enabled: enabled,
                denyList: deny_list,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Updates one of password strength policies. Based on total length
        # configured, previous password hashes are stored, and users cannot choose a
        # new password that is already stored in the passwird history list, when
        # updating an user password, or setting new one through password recovery.
        #
        # Keep in mind, while password history policy is disabled, the history is not
        # being stored. Enabling the policy will not have any history on existing
        # users, and it will only start to collect and enforce the policy on password
        # changes since the policy is enabled.
        #
        # @param [Integer] total Set the password history length per user. Value can be between 1 and 20, or null to disable the limit.
        #
        # @return [Project]
        def update_password_history_policy(
            total:
        )
            if total.nil?
                raise Appwrite::Exception.new('Missing required parameter: "total"')
            end

            api_path = '/project/policies/password-history'

            api_params = {
                total: total,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Updating this policy allows you to control if password strength is checked
        # against personal data. When enabled, and user sets or changes their
        # password, the password must not contain user ID, name, email or phone
        # number.
        #
        # Custom denyList entries use case-insensitive substring matching and apply
        # only while this policy is enabled. Omit denyList or pass null to preserve
        # it, pass an array to replace it, or pass [] to clear it. Entries are stored
        # without trimming or deduplication. Existing passwords remain valid for
        # sign-in and password confirmation. The combined serialized project
        # authentication configuration must fit within 16,384 characters, even when
        # each list meets its entry limits.
        # Password recovery also checks the recovered user profile, closing the
        # previous gap in profile-based personal-data validation.
        #
        # @param [] enabled Toggle password personal data policy. Set to true if you want to block passwords including user&#039;s personal data, or false to allow it. When changing this policy, existing passwords remain valid.
        # @param [Array] deny_list Custom blocked values using case-insensitive substring matching. Up to 100 entries of 1 to 256 characters. Omit or pass null to preserve, an array to replace, or [] to clear. Combined authentication settings must fit within 16,384 characters.
        #
        # @return [Project]
        def update_password_personal_data_policy(
            enabled:,
            deny_list: nil
        )
            if enabled.nil?
                raise Appwrite::Exception.new('Missing required parameter: "enabled"')
            end

            api_path = '/project/policies/password-personal-data'

            api_params = {
                enabled: enabled,
                denyList: deny_list,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Updating this policy allows you to control if passwords are checked against
        # the Have I Been Pwned breach database. When enabled, every password a user
        # signs up, signs in or resets with is checked and the result is recorded on
        # the user as `passwordPwned`. On its own the policy only records. Enable
        # `users` to reject a breached password when a user signs up or sets a new
        # password, and `sessions` to refuse a sign-in with a breached password until
        # it is reset. Only the first five characters of the password hash are ever
        # shared with the service. Options left out keep their current value.
        #
        # @param [] enabled Toggle password pwned policy. Set to true to check passwords against known data breaches and record the result on the user, or false to never check. Default is true. On its own this only records; use `users` and `sessions` to block. When changing this policy, existing passwords remain valid.
        # @param [] sessions Whether a sign-in with a breached password is refused until the password is reset. Default is false, which allows the sign-in and only records the result.
        # @param [] users Whether a breached password is rejected when a user signs up or sets a new password. Default is false, which allows the password and only records the result.
        #
        # @return [Project]
        def update_password_pwned_policy(
            enabled: nil,
            sessions: nil,
            users: nil
        )
            api_path = '/project/policies/password-pwned'

            api_params = {
                enabled: enabled,
                sessions: sessions,
                users: users,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Require a password reset when an email/password sign-in uses a password
        # older than the configured maximum age. Options left out keep their current
        # value.
        #
        # @param [] enabled Enable password rotation. Disabled by default.
        # @param [Integer] max_age Maximum password age in seconds. Minimum allowed value is 86400 seconds (1 day), and maximum is 10 years, which is 315360000 seconds. Defaults to 1 year, which is 31536000 seconds.
        #
        # @return [Project]
        def update_password_rotation_policy(
            enabled: nil,
            max_age: nil
        )
            api_path = '/project/policies/password-rotation'

            api_params = {
                enabled: enabled,
                maxAge: max_age,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Update the password strength requirements for users in the project.
        #
        # @param [Integer] min Minimum password length. Value must be between 8 and 256. Default is 8.
        # @param [] uppercase Whether passwords must include at least one uppercase letter.
        # @param [] lowercase Whether passwords must include at least one lowercase letter.
        # @param [] number Whether passwords must include at least one number.
        # @param [] symbols Whether passwords must include at least one symbol.
        #
        # @return [PolicyPasswordStrength]
        def update_password_strength_policy(
            min: nil,
            uppercase: nil,
            lowercase: nil,
            number: nil,
            symbols: nil
        )
            api_path = '/project/policies/password-strength'

            api_params = {
                min: min,
                uppercase: uppercase,
                lowercase: lowercase,
                number: number,
                symbols: symbols,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::PolicyPasswordStrength
            )
        end

        # Updating this policy allows you to control if email alert is sent upon
        # session creation. When enabled, and user signs into their account, they
        # will be sent an email notification. There is an exception, the first
        # session after a new sign up does not trigger an alert, even if the policy
        # is enabled.
        #
        # @param [] enabled Toggle session alert policy. Set to true if you want users to receive email notifications when a sessions are created for their users, or false to not send email alerts.
        #
        # @return [Project]
        def update_session_alert_policy(
            enabled:
        )
            if enabled.nil?
                raise Appwrite::Exception.new('Missing required parameter: "enabled"')
            end

            api_path = '/project/policies/session-alert'

            api_params = {
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Update maximum duration how long sessions created within a project should
        # stay active for.
        #
        # @param [Integer] duration Maximum session length in seconds. Minium allowed value is 60 seconds, and maximum is 1 year, which is 31536000 seconds.
        #
        # @return [Project]
        def update_session_duration_policy(
            duration:
        )
            if duration.nil?
                raise Appwrite::Exception.new('Missing required parameter: "duration"')
            end

            api_path = '/project/policies/session-duration'

            api_params = {
                duration: duration,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Updating this policy allows you to control if existing sessions should be
        # invalidated when a password of a user is changed. When enabled, and user
        # changes their password, they will be logged out of all their devices.
        #
        # @param [] enabled Toggle session invalidation policy. Set to true if you want password change to invalidate all sessions of an user, or false to keep sessions active.
        #
        # @return [Project]
        def update_session_invalidation_policy(
            enabled:
        )
            if enabled.nil?
                raise Appwrite::Exception.new('Missing required parameter: "enabled"')
            end

            api_path = '/project/policies/session-invalidation'

            api_params = {
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Update the maximum number of sessions allowed per user. When the limit is
        # hit, the oldest session will be deleted to make room for new one.
        #
        # @param [Integer] total Set the maximum number of sessions allowed per user. Value can be between 1 and 100.
        #
        # @return [Project]
        def update_session_limit_policy(
            total:
        )
            if total.nil?
                raise Appwrite::Exception.new('Missing required parameter: "total"')
            end

            api_path = '/project/policies/session-limit'

            api_params = {
                total: total,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Update the maximum number of users in the project. When the limit is hit or
        # amount of existing users already exceeded the limit, all users remain
        # active, but new user sign up will be prohibited.
        #
        # @param [Integer] total Set the maximum number of users allowed in the project. Value can be between 0 and 10000. Use 0 or null to disable the limit.
        #
        # @return [Project]
        def update_user_limit_policy(
            total:
        )
            if total.nil?
                raise Appwrite::Exception.new('Missing required parameter: "total"')
            end

            api_path = '/project/policies/user-limit'

            api_params = {
                total: total,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Get a policy by its unique ID. This endpoint returns the current
        # configuration for the requested project policy.
        #
        # @param [ProjectPolicyId] policy_id Policy ID. Can be one of: password-dictionary, password-history, password-strength, password-personal-data, password-pwned, password-rotation, session-alert, session-duration, session-invalidation, session-limit, user-limit, membership-privacy, mfa-factors, deny-aliased-email, deny-disposable-email, deny-free-email, deny-corporate-email, deny-realtime-guests, passkey, account-devices, ai-data.
        #
        # @return [PolicyPasswordDictionary, PolicyPasswordHistory, PolicyPasswordStrength, PolicyPasswordPersonalData, PolicyPasswordPwned, PolicyPasswordRotation, PolicySessionAlert, PolicySessionDuration, PolicySessionInvalidation, PolicySessionLimit, PolicyUserLimit, PolicyMembershipPrivacy, PolicyMfaFactors, PolicyDenyAliasedEmail, PolicyDenyDisposableEmail, PolicyDenyFreeEmail, PolicyDenyCorporateEmail, PolicyDenyRealtimeGuests, PolicyPasskey, PolicyAccountDevices, PolicyAiData]
        def get_policy(
            policy_id:
        )
            if policy_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "policyId"')
            end

            api_path = '/project/policies/{policyId}'
                .gsub('{policyId}', @client.encode_path(policy_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            response = @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )

            unless response.is_a?(Hash)
                raise Exception, "Expected object response when hydrating a response model"
            end

            if response['$id'] == 'password-dictionary'

                return Models::PolicyPasswordDictionary.from(map: response)
            end

            if response['$id'] == 'password-history'

                return Models::PolicyPasswordHistory.from(map: response)
            end

            if response['$id'] == 'password-strength'

                return Models::PolicyPasswordStrength.from(map: response)
            end

            if response['$id'] == 'password-personal-data'

                return Models::PolicyPasswordPersonalData.from(map: response)
            end

            if response['$id'] == 'password-pwned'

                return Models::PolicyPasswordPwned.from(map: response)
            end

            if response['$id'] == 'password-rotation'

                return Models::PolicyPasswordRotation.from(map: response)
            end

            if response['$id'] == 'session-alert'

                return Models::PolicySessionAlert.from(map: response)
            end

            if response['$id'] == 'session-duration'

                return Models::PolicySessionDuration.from(map: response)
            end

            if response['$id'] == 'session-invalidation'

                return Models::PolicySessionInvalidation.from(map: response)
            end

            if response['$id'] == 'session-limit'

                return Models::PolicySessionLimit.from(map: response)
            end

            if response['$id'] == 'user-limit'

                return Models::PolicyUserLimit.from(map: response)
            end

            if response['$id'] == 'membership-privacy'

                return Models::PolicyMembershipPrivacy.from(map: response)
            end

            if response['$id'] == 'mfa-factors'

                return Models::PolicyMfaFactors.from(map: response)
            end

            if response['$id'] == 'deny-aliased-email'

                return Models::PolicyDenyAliasedEmail.from(map: response)
            end

            if response['$id'] == 'deny-disposable-email'

                return Models::PolicyDenyDisposableEmail.from(map: response)
            end

            if response['$id'] == 'deny-free-email'

                return Models::PolicyDenyFreeEmail.from(map: response)
            end

            if response['$id'] == 'deny-corporate-email'

                return Models::PolicyDenyCorporateEmail.from(map: response)
            end

            if response['$id'] == 'deny-realtime-guests'

                return Models::PolicyDenyRealtimeGuests.from(map: response)
            end

            if response['$id'] == 'passkey'

                return Models::PolicyPasskey.from(map: response)
            end

            if response['$id'] == 'account-devices'

                return Models::PolicyAccountDevices.from(map: response)
            end

            if response['$id'] == 'ai-data'

                return Models::PolicyAiData.from(map: response)
            end

            raise Exception, "Unable to match response to any expected response model"
        end

        # Get the project preferences. Preferences are a key-value object stored on
        # the project for anyone working on it.
        #
        #
        # @return [Preferences]
        def get_prefs()
            api_path = '/project/prefs'

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Preferences
            )
        end

        # Update the project preferences. The object you pass is stored as is and
        # replaces any previous value. The maximum allowed prefs size is 64kB and
        # throws an error if exceeded.
        #
        # @param [Hash] prefs Prefs key-value JSON object.
        #
        # @return [Preferences]
        def update_prefs(
            prefs:
        )
            if prefs.nil?
                raise Appwrite::Exception.new('Missing required parameter: "prefs"')
            end

            api_path = '/project/prefs'

            api_params = {
                prefs: prefs,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PUT',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Preferences
            )
        end

        # Update properties of a specific protocol. Use this endpoint to enable or
        # disable a protocol in your project.
        #
        # @param [ProjectProtocolId] protocol_id Protocol name. Can be one of: rest, graphql, websocket
        # @param [] enabled Protocol status.
        #
        # @return [Project]
        def update_protocol(
            protocol_id:,
            enabled:
        )
            if protocol_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "protocolId"')
            end

            if enabled.nil?
                raise Appwrite::Exception.new('Missing required parameter: "enabled"')
            end

            api_path = '/project/protocols/{protocolId}'
                .gsub('{protocolId}', @client.encode_path(protocol_id))

            api_params = {
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Update properties of a specific service. Use this endpoint to enable or
        # disable a service in your project.
        #
        # @param [ProjectServiceId] service_id Service name. Can be one of: account, avatars, databases, tablesdb, locale, health, project, storage, teams, users, vcs, sites, functions, proxy, graphql, migrations, messaging, advisor, oauth2
        # @param [] enabled Service status.
        #
        # @return [Project]
        def update_service(
            service_id:,
            enabled:
        )
            if service_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "serviceId"')
            end

            if enabled.nil?
                raise Appwrite::Exception.new('Missing required parameter: "enabled"')
            end

            api_path = '/project/services/{serviceId}'
                .gsub('{serviceId}', @client.encode_path(service_id))

            api_params = {
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Delete all sessions in the project. Any session created before this request
        # will be invalidated immediately: users will be signed out of every active
        # client (web, mobile, server SDKs, JWTs), and will be able to sign in again
        # afterwards. API keys are not affected by this action.
        #
        #
        # @return []
        def delete_sessions()
            api_path = '/project/sessions'

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'DELETE',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # Update the SMTP configuration for your project. Use this endpoint to
        # configure your project&#039;s SMTP provider with your custom settings for
        # sending transactional emails.
        #
        # @param [String] host SMTP server hostname (domain)
        # @param [Integer] port SMTP server port
        # @param [String] username SMTP server username. Pass an empty string to clear a previously set value.
        # @param [String] password SMTP server password. Pass an empty string to clear a previously set value. This property is stored securely and cannot be read in future (write-only).
        # @param [String] sender_email Email address shown in inbox as the sender of the email. Pass an empty string to clear a previously set value.
        # @param [String] sender_name Name shown in inbox as the sender of the email. Pass an empty string to clear a previously set value.
        # @param [String] reply_to_email Email used when user replies to the email. Pass an empty string to clear a previously set value.
        # @param [String] reply_to_name Name used when user replies to the email. Pass an empty string to clear a previously set value.
        # @param [ProjectSMTPSecure] secure Configures if communication with SMTP server is encrypted. Allowed values are: tls, ssl. Leave empty for no encryption.
        # @param [] enabled Enable or disable custom SMTP. Custom SMTP is useful for branding purposes, but also allows use of custom email templates.
        #
        # @return [Project]
        def update_smtp(
            host: nil,
            port: nil,
            username: nil,
            password: nil,
            sender_email: nil,
            sender_name: nil,
            reply_to_email: nil,
            reply_to_name: nil,
            secure: nil,
            enabled: nil
        )
            api_path = '/project/smtp'

            api_params = {
                host: host,
                port: port,
                username: username,
                password: password,
                senderEmail: sender_email,
                senderName: sender_name,
                replyToEmail: reply_to_email,
                replyToName: reply_to_name,
                secure: secure,
                enabled: enabled,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Project
            )
        end

        # Send a test email to verify SMTP configuration.
        #
        # @param [Array] emails Array of emails to send test email to. Maximum of 10 emails are allowed.
        #
        # @return []
        def create_smtp_test(
            emails:
        )
            if emails.nil?
                raise Appwrite::Exception.new('Missing required parameter: "emails"')
            end

            api_path = '/project/smtp/tests'

            api_params = {
                emails: emails,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # Get a list of all custom email templates configured for the project. This
        # endpoint returns an array of all configured email templates and their
        # locales.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Only supported methods are limit and offset
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [EmailTemplateList]
        def list_email_templates(
            queries: nil,
            total: nil
        )
            api_path = '/project/templates/email'

            api_params = {
                queries: queries,
                total: total,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::EmailTemplateList
            )
        end

        # Update a custom email template for the specified locale and type. Use this
        # endpoint to modify the content of your email templates.
        #
        # @param [ProjectEmailTemplateId] template_id Custom email template type. Can be one of: verification, magicSession, recovery, invitation, mfaChallenge, sessionAlert, otpSession, otpVerification, otpRecovery
        # @param [ProjectEmailTemplateLocale] locale Custom email template locale. If left empty, the fallback locale (en) will be used.
        # @param [String] subject Subject of the email template. Can be up to 255 characters.
        # @param [String] message Plain or HTML body of the email template message. Can be up to 10MB of content.
        # @param [String] sender_name Name of the email sender.
        # @param [String] sender_email Email of the sender. Pass an empty string to clear a previously set value.
        # @param [String] reply_to_email Reply to email. Pass an empty string to clear a previously set value.
        # @param [String] reply_to_name Reply to name.
        #
        # @return [EmailTemplate]
        def update_email_template(
            template_id:,
            locale: nil,
            subject: nil,
            message: nil,
            sender_name: nil,
            sender_email: nil,
            reply_to_email: nil,
            reply_to_name: nil
        )
            if template_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "templateId"')
            end

            api_path = '/project/templates/email'

            api_params = {
                templateId: template_id,
                locale: locale,
                subject: subject,
                message: message,
                senderName: sender_name,
                senderEmail: sender_email,
                replyToEmail: reply_to_email,
                replyToName: reply_to_name,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::EmailTemplate
            )
        end

        # Get a custom email template for the specified locale and type. This
        # endpoint returns the template content, subject, and other configuration
        # details.
        #
        # @param [ProjectEmailTemplateId] template_id Custom email template type. Can be one of: verification, magicSession, recovery, invitation, mfaChallenge, sessionAlert, otpSession, otpVerification, otpRecovery
        # @param [ProjectEmailTemplateLocale] locale Custom email template locale. If left empty, the fallback locale (en) will be used.
        #
        # @return [EmailTemplate]
        def get_email_template(
            template_id:,
            locale: nil
        )
            if template_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "templateId"')
            end

            api_path = '/project/templates/email/{templateId}'
                .gsub('{templateId}', @client.encode_path(template_id))

            api_params = {
                locale: locale,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::EmailTemplate
            )
        end

        # Get a list of all project environment variables.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: key, resourceType, resourceId, secret
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [VariableList]
        def list_variables(
            queries: nil,
            total: nil
        )
            api_path = '/project/variables'

            api_params = {
                queries: queries,
                total: total,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::VariableList
            )
        end

        # Create a new project environment variable. These variables can be accessed
        # by all functions and sites in the project.
        #
        # @param [String] variable_id Variable unique ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] key Variable key. Letters, digits and underscores only, must not start with a digit. Max length: 255 chars.
        # @param [String] value Variable value. Max length: 8192 chars.
        # @param [] secret Secret variables can be updated or deleted, but only projects can read them during build and runtime.
        # @param [String] description Optional description for the variable.
        #
        # @return [Variable]
        def create_variable(
            variable_id:,
            key:,
            value:,
            secret: nil,
            description: nil
        )
            if variable_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "variableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if value.nil?
                raise Appwrite::Exception.new('Missing required parameter: "value"')
            end

            api_path = '/project/variables'

            api_params = {
                variableId: variable_id,
                key: key,
                value: value,
                secret: secret,
                description: description,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Variable
            )
        end

        # Get a variable by its unique ID.
        #
        # @param [String] variable_id Variable unique ID.
        #
        # @return [Variable]
        def get_variable(
            variable_id:
        )
            if variable_id.nil? || variable_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "variableId"')
            end

            api_path = '/project/variables/{variableId}'
                .gsub('{variableId}', @client.encode_path(variable_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Variable
            )
        end

        # Update variable by its unique ID.
        #
        # @param [String] variable_id Variable unique ID.
        # @param [String] key Variable key. Letters, digits and underscores only, must not start with a digit. Max length: 255 chars.
        # @param [String] value Variable value. Max length: 8192 chars.
        # @param [] secret Secret variables can be updated or deleted, but only projects can read them during build and runtime.
        # @param [String] description Optional description for the variable.
        #
        # @return [Variable]
        def update_variable(
            variable_id:,
            key: nil,
            value: nil,
            secret: nil,
            description: nil
        )
            if variable_id.nil? || variable_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "variableId"')
            end

            api_path = '/project/variables/{variableId}'
                .gsub('{variableId}', @client.encode_path(variable_id))

            api_params = {
                key: key,
                value: value,
                secret: secret,
                description: description,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PUT',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Variable
            )
        end

        # Delete a variable by its unique ID.
        #
        # @param [String] variable_id Variable unique ID.
        #
        # @return []
        def delete_variable(
            variable_id:
        )
            if variable_id.nil? || variable_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "variableId"')
            end

            api_path = '/project/variables/{variableId}'
                .gsub('{variableId}', @client.encode_path(variable_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'DELETE',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # Get a list of video profiles in the current project (`GET
        # /v1/project/videos/profiles`). Every profile is returned regardless of
        # codec. Filter with `queries`, for example `Query.equal(&#039;codec&#039;, [&#039;h264&#039;])`
        # for one encode ladder, or on `name`, `width`, `height`, `videoBitRate` and
        # `audioBitRate`. Search with `Query.search()` on the `search` attribute.
        #
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: name, codec, width, height, videoBitRate, audioBitRate, search
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [VideoProfileList]
        def list_video_profiles(
            queries: nil,
            total: nil
        )
            api_path = '/project/videos/profiles'

            api_params = {
                queries: queries,
                total: total,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::VideoProfileList
            )
        end

        # Create a video profile (`POST /v1/project/videos/profiles`) describing an
        # encoding target: output dimensions, video/audio bitrates, and encode codec.
        # Only codecs enabled on this instance are accepted; the default is `h264`. A
        # disabled codec is rejected. Creating a profile with the same width, height,
        # bitrates, and codec fails with `video_profile_already_exists`. Bitrates are
        # in bits per second and must be multiples of 1000. Renditions are encoded
        # against a profile.
        #
        #
        # @param [String] profile_id Video profile ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] name Video profile name.
        # @param [Integer] video_bit_rate Target video bitrate in bits per second. Must be a multiple of 1000.
        # @param [Integer] audio_bit_rate Target audio bitrate in bits per second. Must be a multiple of 1000.
        # @param [Integer] width Target video width in pixels. Must be an even number.
        # @param [Integer] height Target video height in pixels. Must be an even number.
        # @param [VideoCodecId] codec Video encode codec. Codecs not enabled on this instance are rejected. Defaults to `h264`.
        #
        # @return [VideoProfile]
        def create_video_profile(
            profile_id:,
            name:,
            video_bit_rate:,
            audio_bit_rate:,
            width:,
            height:,
            codec: nil
        )
            if profile_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "profileId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if video_bit_rate.nil?
                raise Appwrite::Exception.new('Missing required parameter: "videoBitRate"')
            end

            if audio_bit_rate.nil?
                raise Appwrite::Exception.new('Missing required parameter: "audioBitRate"')
            end

            if width.nil?
                raise Appwrite::Exception.new('Missing required parameter: "width"')
            end

            if height.nil?
                raise Appwrite::Exception.new('Missing required parameter: "height"')
            end

            api_path = '/project/videos/profiles'

            api_params = {
                profileId: profile_id,
                name: name,
                videoBitRate: video_bit_rate,
                audioBitRate: audio_bit_rate,
                width: width,
                height: height,
                codec: codec,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::VideoProfile
            )
        end

        # Get a video profile by its unique ID (`GET
        # /v1/project/videos/profiles/:profileId`).
        #
        #
        # @param [String] profile_id Video profile unique ID.
        #
        # @return [VideoProfile]
        def get_video_profile(
            profile_id:
        )
            if profile_id.nil? || profile_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "profileId"')
            end

            api_path = '/project/videos/profiles/{profileId}'
                .gsub('{profileId}', @client.encode_path(profile_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::VideoProfile
            )
        end

        # Update a video profile by its unique ID (`PATCH
        # /v1/project/videos/profiles/:profileId`). Existing renditions are not
        # re-encoded. Changing the profile onto the same width, height, bitrates, and
        # codec as another profile fails with `video_profile_already_exists`.
        #
        #
        # @param [String] profile_id Video profile unique ID.
        # @param [String] name Video profile name.
        # @param [Integer] video_bit_rate Target video bitrate in bits per second. Must be a multiple of 1000.
        # @param [Integer] audio_bit_rate Target audio bitrate in bits per second. Must be a multiple of 1000.
        # @param [Integer] width Target video width in pixels. Must be an even number.
        # @param [Integer] height Target video height in pixels. Must be an even number.
        #
        # @return [VideoProfile]
        def update_video_profile(
            profile_id:,
            name: nil,
            video_bit_rate: nil,
            audio_bit_rate: nil,
            width: nil,
            height: nil
        )
            if profile_id.nil? || profile_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "profileId"')
            end

            api_path = '/project/videos/profiles/{profileId}'
                .gsub('{profileId}', @client.encode_path(profile_id))

            api_params = {
                name: name,
                videoBitRate: video_bit_rate,
                audioBitRate: audio_bit_rate,
                width: width,
                height: height,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::VideoProfile
            )
        end

        # Delete a video profile by its unique ID (`DELETE
        # /v1/project/videos/profiles/:profileId`). Renditions already encoded
        # against it are left in place.
        #
        #
        # @param [String] profile_id Video profile unique ID.
        #
        # @return []
        def delete_video_profile(
            profile_id:
        )
            if profile_id.nil? || profile_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "profileId"')
            end

            api_path = '/project/videos/profiles/{profileId}'
                .gsub('{profileId}', @client.encode_path(profile_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'DELETE',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end
    end
end
