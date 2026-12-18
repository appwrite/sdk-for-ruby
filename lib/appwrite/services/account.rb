# frozen_string_literal: true

module Appwrite
    class Account < Service
        def initialize(client)
            @client = client
        end

        # Get the currently logged in user.
        #
        #
        # @return [User]
        def get()
            api_path = '/account'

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
                response_type: Models::User
            )
        end

        # Use this endpoint to allow a new user to register a new account in your
        # project. After the user registration completes successfully, you can use
        # the
        # [/account/verfication](https://appwrite.io/docs/references/cloud/client-web/account#createVerification)
        # route to start verifying the user email address. To allow the new user to
        # login to their new account, you need to create a new [account
        # session](https://appwrite.io/docs/references/cloud/client-web/account#createEmailSession).
        #
        # @param [String] user_id User ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] email User email.
        # @param [String] password New user password. Must be between 8 and 256 chars.
        # @param [String] name User name. Max length: 128 chars.
        #
        # @return [User]
        def create(
            user_id:,
            email:,
            password:,
            name: nil
        )
            if user_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "userId"')
            end

            if email.nil?
                raise Appwrite::Exception.new('Missing required parameter: "email"')
            end

            if password.nil?
                raise Appwrite::Exception.new('Missing required parameter: "password"')
            end

            api_path = '/account'

            api_params = {
                userId: user_id,
                email: email,
                password: password,
                name: name,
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
                response_type: Models::User
            )
        end

        # Get a list of the OAuth2 consents the current user has given to third-party
        # apps.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [Oauth2ConsentList]
        def list_consents(
            queries: nil,
            total: nil
        )
            api_path = '/account/consents'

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
                response_type: Models::Oauth2ConsentList
            )
        end

        # Get an OAuth2 consent the current user has given to a third-party app by
        # its unique ID.
        #
        # @param [String] consent_id Consent unique ID.
        #
        # @return [Oauth2Consent]
        def get_consent(
            consent_id:
        )
            if consent_id.nil? || consent_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "consentId"')
            end

            api_path = '/account/consents/{consentId}'
                .gsub('{consentId}', @client.encode_path(consent_id))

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
                response_type: Models::Oauth2Consent
            )
        end

        # Delete an OAuth2 consent by its unique ID. All token families issued under
        # the consent are revoked, and the app must ask for consent again to regain
        # access.
        #
        # @param [String] consent_id Consent unique ID.
        #
        # @return []
        def delete_consent(
            consent_id:
        )
            if consent_id.nil? || consent_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "consentId"')
            end

            api_path = '/account/consents/{consentId}'
                .gsub('{consentId}', @client.encode_path(consent_id))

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

        # Get a list of the token families issued under an OAuth2 consent. Each entry
        # represents one authorized device or session; the token secrets themselves
        # are never returned.
        #
        # @param [String] consent_id Consent unique ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [Oauth2ConsentTokenList]
        def list_consent_tokens(
            consent_id:,
            queries: nil,
            total: nil
        )
            if consent_id.nil? || consent_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "consentId"')
            end

            api_path = '/account/consents/{consentId}/tokens'
                .gsub('{consentId}', @client.encode_path(consent_id))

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
                response_type: Models::Oauth2ConsentTokenList
            )
        end

        # Get a token family issued under an OAuth2 consent by its unique ID. The
        # token secrets themselves are never returned.
        #
        # @param [String] consent_id Consent unique ID.
        # @param [String] token_id Token unique ID.
        #
        # @return [Oauth2ConsentToken]
        def get_consent_token(
            consent_id:,
            token_id:
        )
            if consent_id.nil? || consent_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "consentId"')
            end

            if token_id.nil? || token_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tokenId"')
            end

            api_path = '/account/consents/{consentId}/tokens/{tokenId}'
                .gsub('{consentId}', @client.encode_path(consent_id))
                .gsub('{tokenId}', @client.encode_path(token_id))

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
                response_type: Models::Oauth2ConsentToken
            )
        end

        # Delete a token family issued under an OAuth2 consent by its unique ID. The
        # access and refresh tokens of the family stop working immediately; other
        # token families and the consent itself are unaffected.
        #
        # @param [String] consent_id Consent unique ID.
        # @param [String] token_id Token unique ID.
        #
        # @return []
        def delete_consent_token(
            consent_id:,
            token_id:
        )
            if consent_id.nil? || consent_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "consentId"')
            end

            if token_id.nil? || token_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tokenId"')
            end

            api_path = '/account/consents/{consentId}/tokens/{tokenId}'
                .gsub('{consentId}', @client.encode_path(consent_id))
                .gsub('{tokenId}', @client.encode_path(token_id))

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

        # Create an account switching device. A device is a container, scoped to one
        # browser or app install, that holds multiple sessions and tracks which one
        # is active. Once a device exists, session creation endpoints attach the new
        # session to it automatically, so a single browser can stay signed in to
        # several accounts and switch between them. A device holds at most one
        # session per user: signing in again as a user it already holds replaces that
        # user&#039;s session. The device lives as long as its newest session.
        #
        # The device secret is returned in a cookie. Run this on app start: if the
        # browser already has a valid device, the existing one is returned with the
        # same status code instead of an error, so it is always safe to call.
        #
        # Every session that joins the device rotates the device secret and re-issues
        # the cookie, so an earlier copy of the secret stops working. A client that
        # keeps the secret itself, rather than relying on the cookie, must replace it
        # from each session response.
        #
        #
        # @return [Device]
        def create_device()
            api_path = '/account/devices'

            api_params = {}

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
                response_type: Models::Device
            )
        end

        # Get the account switching device for the current browser, including every
        # session it holds, the name of the user each session belongs to, and the ID
        # of the active session. Use the string &#039;current&#039; to reference the current
        # browser&#039;s device.
        #
        # @param [String] device_id Device ID. Use the string &#039;current&#039; to reference the device of the current browser.
        #
        # @return [Device]
        def get_device(
            device_id:
        )
            if device_id.nil? || device_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "deviceId"')
            end

            api_path = '/account/devices/{deviceId}'
                .gsub('{deviceId}', @client.encode_path(device_id))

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
                response_type: Models::Device
            )
        end

        # Delete the account switching device for the current browser. Every session
        # the device holds is signed out, each firing its own session delete event,
        # the device is removed, and both the device and session cookies are cleared.
        # Use the string &#039;current&#039; to reference the current browser&#039;s device.
        #
        # @param [String] device_id Device ID. Use the string &#039;current&#039; to reference the device of the current browser.
        #
        # @return []
        def delete_device(
            device_id:
        )
            if device_id.nil? || device_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "deviceId"')
            end

            api_path = '/account/devices/{deviceId}'
                .gsub('{deviceId}', @client.encode_path(device_id))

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

        # Switch the active account on an account switching device to one of the
        # sessions it holds. The chosen session becomes active and its secret is
        # written to the browser&#039;s session cookie, so subsequent requests
        # authenticate as that account. Use the string &#039;current&#039; to reference the
        # current browser&#039;s device.
        #
        # Switching rotates the chosen session&#039;s secret. Any other holder of that
        # session, such as a copy kept elsewhere, stops working, so a session should
        # not be shared across devices.
        #
        # @param [String] device_id Device ID. Use the string &#039;current&#039; to reference the device of the current browser.
        # @param [String] session_id ID of the session, held by the device, to make active.
        #
        # @return [Session]
        def update_device_session(
            device_id:,
            session_id:
        )
            if device_id.nil? || device_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "deviceId"')
            end

            if session_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "sessionId"')
            end

            api_path = '/account/devices/{deviceId}/session'
                .gsub('{deviceId}', @client.encode_path(device_id))

            api_params = {
                sessionId: session_id,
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
                response_type: Models::Session
            )
        end

        # Update currently logged in user account email address. After changing user
        # address, the user confirmation status will get reset. A new confirmation
        # email is not sent automatically however you can use the send confirmation
        # email endpoint again to send the confirmation email. For security measures,
        # user password is required to complete this request.
        # This endpoint can also be used to convert an anonymous account to a normal
        # one, by passing an email address and a new password.
        #
        #
        # @param [String] email User email.
        # @param [String] password User password. Must be at least 8 chars.
        #
        # @return [User]
        def update_email(
            email:,
            password:
        )
            if email.nil?
                raise Appwrite::Exception.new('Missing required parameter: "email"')
            end

            if password.nil?
                raise Appwrite::Exception.new('Missing required parameter: "password"')
            end

            api_path = '/account/email'

            api_params = {
                email: email,
                password: password,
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
                response_type: Models::User
            )
        end

        # Get the list of identities for the currently logged in user.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: userId, provider, providerUid, providerEmail, providerAccessTokenExpiry
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [IdentityList]
        def list_identities(
            queries: nil,
            total: nil
        )
            api_path = '/account/identities'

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
                response_type: Models::IdentityList
            )
        end

        # Delete an identity by its unique ID.
        #
        # @param [String] identity_id Identity ID.
        #
        # @return []
        def delete_identity(
            identity_id:
        )
            if identity_id.nil? || identity_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "identityId"')
            end

            api_path = '/account/identities/{identityId}'
                .gsub('{identityId}', @client.encode_path(identity_id))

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

        # Get the team memberships of the currently logged in user.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: userId, teamId, invited, joined, confirm, roles
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [MembershipList]
        def list_memberships(
            queries: nil,
            total: nil
        )
            api_path = '/account/memberships'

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
                response_type: Models::MembershipList
            )
        end

        # Enable or disable MFA on an account.
        #
        # @param [] mfa Enable or disable MFA.
        #
        # @return [User]
        def update_mfa(
            mfa:
        )
            if mfa.nil?
                raise Appwrite::Exception.new('Missing required parameter: "mfa"')
            end

            api_path = '/account/mfa'

            api_params = {
                mfa: mfa,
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
                response_type: Models::User
            )
        end

        # Add an authenticator app to be used as an MFA factor. Verify the
        # authenticator using the [verify
        # authenticator](/docs/references/cloud/client-web/account#updateMfaAuthenticator)
        # method.
        #
        # @param [AuthenticatorType] type Type of authenticator. Must be `totp`
        #
        # @return [MfaType]
        def create_mfa_authenticator(
            type:
        )
            if type.nil?
                raise Appwrite::Exception.new('Missing required parameter: "type"')
            end

            api_path = '/account/mfa/authenticators/{type}'
                .gsub('{type}', @client.encode_path(type))

            api_params = {}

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
                response_type: Models::MfaType
            )
        end

        # Verify an authenticator app after adding it using the [add
        # authenticator](/docs/references/cloud/client-web/account#createMfaAuthenticator)
        # method.
        #
        # @param [AuthenticatorType] type Type of authenticator.
        # @param [String] otp Valid verification token.
        #
        # @return [User]
        def update_mfa_authenticator(
            type:,
            otp:
        )
            if type.nil?
                raise Appwrite::Exception.new('Missing required parameter: "type"')
            end

            if otp.nil?
                raise Appwrite::Exception.new('Missing required parameter: "otp"')
            end

            api_path = '/account/mfa/authenticators/{type}'
                .gsub('{type}', @client.encode_path(type))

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
                response_type: Models::User
            )
        end

        # Delete an authenticator for a user by ID.
        #
        # @param [AuthenticatorType] type Type of authenticator.
        #
        # @return []
        def delete_mfa_authenticator(
            type:
        )
            if type.nil?
                raise Appwrite::Exception.new('Missing required parameter: "type"')
            end

            api_path = '/account/mfa/authenticators/{type}'
                .gsub('{type}', @client.encode_path(type))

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

        # Begin the process of MFA verification after sign-in. Finish the flow with
        # [updateMfaChallenge](/docs/references/cloud/client-web/account#updateMfaChallenge)
        # method.
        #
        # @param [AuthenticationFactor] factor Factor used for verification. Must be one of following: `email`, `phone`, `totp`, `recoveryCode`, `custom`.
        #
        # @return [MfaChallenge]
        def create_mfa_challenge(
            factor:
        )
            if factor.nil?
                raise Appwrite::Exception.new('Missing required parameter: "factor"')
            end

            api_path = '/account/mfa/challenges'

            api_params = {
                factor: factor,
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
                response_type: Models::MfaChallenge
            )
        end

        # Complete the MFA challenge by providing the one-time password. Finish the
        # process of MFA verification by providing the one-time password. To begin
        # the flow, use
        # [createMfaChallenge](/docs/references/cloud/client-web/account#createMfaChallenge)
        # method.
        #
        # @param [String] challenge_id ID of the challenge.
        # @param [String] otp Valid verification token.
        #
        # @return [Session]
        def update_mfa_challenge(
            challenge_id:,
            otp:
        )
            if challenge_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "challengeId"')
            end

            if otp.nil?
                raise Appwrite::Exception.new('Missing required parameter: "otp"')
            end

            api_path = '/account/mfa/challenges'

            api_params = {
                challengeId: challenge_id,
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
                response_type: Models::Session
            )
        end

        # List the factors available on the account to be used as a MFA challange.
        #
        #
        # @return [MfaFactors]
        def list_mfa_factors()
            api_path = '/account/mfa/factors'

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
                response_type: Models::MfaFactors
            )
        end

        # Get recovery codes that can be used as backup for MFA flow. Before getting
        # codes, they must be generated using
        # [createMfaRecoveryCodes](/docs/references/cloud/client-web/account#createMfaRecoveryCodes)
        # method. An OTP challenge is required to read recovery codes.
        #
        #
        # @return [MfaRecoveryCodes]
        def get_mfa_recovery_codes()
            api_path = '/account/mfa/recovery-codes'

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
                response_type: Models::MfaRecoveryCodes
            )
        end

        # Generate recovery codes as backup for MFA flow. It&#039;s recommended to
        # generate and show them immediately after the user successfully adds their
        # authenticator. Once MFA is enabled on the account, a recent MFA challenge
        # is required to generate them. Recovery codes can be used as a MFA
        # verification type in
        # [createMfaChallenge](/docs/references/cloud/client-web/account#createMfaChallenge)
        # method.
        #
        #
        # @return [MfaRecoveryCodes]
        def create_mfa_recovery_codes()
            api_path = '/account/mfa/recovery-codes'

            api_params = {}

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
                response_type: Models::MfaRecoveryCodes
            )
        end

        # Regenerate recovery codes that can be used as backup for MFA flow. Before
        # regenerating codes, they must be first generated using
        # [createMfaRecoveryCodes](/docs/references/cloud/client-web/account#createMfaRecoveryCodes)
        # method. An OTP challenge is required to regenreate recovery codes.
        #
        #
        # @return [MfaRecoveryCodes]
        def update_mfa_recovery_codes()
            api_path = '/account/mfa/recovery-codes'

            api_params = {}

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
                response_type: Models::MfaRecoveryCodes
            )
        end

        # Update currently logged in user account name.
        #
        # @param [String] name User name. Max length: 128 chars.
        #
        # @return [User]
        def update_name(
            name:
        )
            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            api_path = '/account/name'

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
                response_type: Models::User
            )
        end

        # Get the list of verified passkeys registered by the currently logged in
        # user.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter and order on the following attributes: $id, $createdAt, $updatedAt, name, accessedAt
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [PasskeyList]
        def list_passkeys(
            queries: nil,
            total: nil
        )
            api_path = '/account/passkeys'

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
                response_type: Models::PasskeyList
            )
        end

        # Start registering a passkey for the currently logged in user. The session
        # must have signed in or completed an MFA challenge within the last 10
        # minutes. Pass the returned `publicKey` options to
        # `navigator.credentials.create()`, then complete the registration with
        # [Update passkey
        # verification](/docs/references/cloud/client-web/account#updatePasskeyVerification).
        # The passkey stays pending until verified, and the challenge expires after 5
        # minutes.
        #
        # @param [String] passkey_id Passkey ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] name Passkey name, shown when listing passkeys. Max length: 128 chars.
        #
        # @return [PasskeyChallenge]
        def create_passkey(
            passkey_id: nil,
            name: nil
        )
            api_path = '/account/passkeys'

            api_params = {
                passkeyId: passkey_id,
                name: name,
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
                response_type: Models::PasskeyChallenge
            )
        end

        # Get a verified passkey of the currently logged in user by its unique ID.
        #
        # @param [String] passkey_id Passkey ID.
        #
        # @return [Passkey]
        def get_passkey(
            passkey_id:
        )
            if passkey_id.nil? || passkey_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "passkeyId"')
            end

            api_path = '/account/passkeys/{passkeyId}'
                .gsub('{passkeyId}', @client.encode_path(passkey_id))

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
                response_type: Models::Passkey
            )
        end

        # Rename a passkey of the currently logged in user.
        #
        # @param [String] passkey_id Passkey ID.
        # @param [String] name Passkey name. Max length: 128 chars.
        #
        # @return [Passkey]
        def update_passkey(
            passkey_id:,
            name:
        )
            if passkey_id.nil? || passkey_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "passkeyId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            api_path = '/account/passkeys/{passkeyId}'
                .gsub('{passkeyId}', @client.encode_path(passkey_id))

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
                response_type: Models::Passkey
            )
        end

        # Delete a passkey from the currently logged in user. The passkey can no
        # longer be used to sign in, although it may remain stored on the user&#039;s
        # device. The session must have signed in or completed an MFA challenge
        # within the last 10 minutes.
        #
        # @param [String] passkey_id Passkey ID.
        #
        # @return []
        def delete_passkey(
            passkey_id:
        )
            if passkey_id.nil? || passkey_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "passkeyId"')
            end

            api_path = '/account/passkeys/{passkeyId}'
                .gsub('{passkeyId}', @client.encode_path(passkey_id))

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

        # Complete a passkey registration started with [Create
        # passkey](/docs/references/cloud/client-web/account#createPasskey). Pass the
        # JSON form of the credential returned by `navigator.credentials.create()`,
        # for example `credential.toJSON()`. Each registration can be verified once;
        # a failed attempt requires starting it again.
        #
        # @param [String] passkey_id Passkey ID.
        # @param [Hash] credential Registration credential returned by the authenticator, in the JSON form produced by `PublicKeyCredential.toJSON()`.
        #
        # @return [Passkey]
        def update_passkey_verification(
            passkey_id:,
            credential:
        )
            if passkey_id.nil? || passkey_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "passkeyId"')
            end

            if credential.nil?
                raise Appwrite::Exception.new('Missing required parameter: "credential"')
            end

            api_path = '/account/passkeys/{passkeyId}/verification'
                .gsub('{passkeyId}', @client.encode_path(passkey_id))

            api_params = {
                credential: credential,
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
                response_type: Models::Passkey
            )
        end

        # Update currently logged in user password. For validation, user is required
        # to pass in the new password, and the old password. For users created with
        # OAuth, Team Invites and Magic URL, oldPassword is optional.
        #
        # @param [String] password New user password. Must be at least 8 chars.
        # @param [String] old_password Current user password. Max length: 256 chars.
        #
        # @return [User]
        def update_password(
            password:,
            old_password: nil
        )
            if password.nil?
                raise Appwrite::Exception.new('Missing required parameter: "password"')
            end

            api_path = '/account/password'

            api_params = {
                password: password,
                oldPassword: old_password,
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
                response_type: Models::User
            )
        end

        # Update the currently logged in user&#039;s phone number. After updating the
        # phone number, the phone verification status will be reset. A confirmation
        # SMS is not sent automatically, however you can use the [POST
        # /account/verification/phone](https://appwrite.io/docs/references/cloud/client-web/account#createPhoneVerification)
        # endpoint to send a confirmation SMS.
        #
        # @param [String] phone Phone number. Format this number with a leading &#039;+&#039; and a country code, e.g., +16175551212.
        # @param [String] password User password. Must be at least 8 chars.
        #
        # @return [User]
        def update_phone(
            phone:,
            password:
        )
            if phone.nil?
                raise Appwrite::Exception.new('Missing required parameter: "phone"')
            end

            if password.nil?
                raise Appwrite::Exception.new('Missing required parameter: "password"')
            end

            api_path = '/account/phone'

            api_params = {
                phone: phone,
                password: password,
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
                response_type: Models::User
            )
        end

        # Get the preferences as a key-value object for the currently logged in user.
        #
        #
        # @return [Preferences]
        def get_prefs()
            api_path = '/account/prefs'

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

        # Update currently logged in user account preferences. The object you pass is
        # stored as is, and replaces any previous value. The maximum allowed prefs
        # size is 64kB and throws error if exceeded.
        #
        # @param [Hash] prefs Prefs key-value JSON object.
        #
        # @return [User]
        def update_prefs(
            prefs:
        )
            if prefs.nil?
                raise Appwrite::Exception.new('Missing required parameter: "prefs"')
            end

            api_path = '/account/prefs'

            api_params = {
                prefs: prefs,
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
                response_type: Models::User
            )
        end

        # Sends the user an email with a temporary secret key for password reset.
        # When the user clicks the confirmation link he is redirected back to your
        # app password reset URL with the secret key and email address values
        # attached to the URL query string. Use the query string params to submit a
        # request to the [PUT
        # /account/recovery](https://appwrite.io/docs/references/cloud/client-web/account#updateRecovery)
        # endpoint to complete the process. The verification link sent to the user&#039;s
        # email address is valid for 1 hour.
        #
        # @param [String] email User email.
        # @param [String] url URL to redirect the user back to your app from the recovery email. Only URLs from hostnames in your project platform list are allowed. This requirement helps to prevent an [open redirect](https://cheatsheetseries.owasp.org/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.html) attack against your project API.
        #
        # @return [Token]
        def create_recovery(
            email:,
            url:
        )
            if email.nil?
                raise Appwrite::Exception.new('Missing required parameter: "email"')
            end

            if url.nil?
                raise Appwrite::Exception.new('Missing required parameter: "url"')
            end

            api_path = '/account/recovery'

            api_params = {
                email: email,
                url: url,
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
                response_type: Models::Token
            )
        end

        # Use this endpoint to complete the user account password reset. Both the
        # **userId** and **secret** arguments will be passed as query parameters to
        # the redirect URL you have provided when sending your request to the [POST
        # /account/recovery](https://appwrite.io/docs/references/cloud/client-web/account#createRecovery)
        # endpoint.
        #
        # Please note that in order to avoid a [Redirect
        # Attack](https://github.com/OWASP/CheatSheetSeries/blob/master/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.md)
        # the only valid redirect URLs are the ones from domains you have set when
        # adding your platforms in the console interface.
        #
        # The new password must satisfy the project&#039;s enabled password policies,
        # including custom deny lists. Dictionary entries match the entire password
        # case-sensitively; personal-data terms match substrings case-insensitively.
        # Personal-data validation runs after token verification against the
        # recovered user&#039;s ID, name, email, and phone, closing the previous recovery
        # gap for profile-based checks. A rejected password leaves the existing
        # credentials unchanged and the recovery token usable.
        #
        #
        # @param [String] user_id User ID.
        # @param [String] secret Valid reset token.
        # @param [String] password New user password. Must be between 8 and 256 chars.
        #
        # @return [Token]
        def update_recovery(
            user_id:,
            secret:,
            password:
        )
            if user_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "userId"')
            end

            if secret.nil?
                raise Appwrite::Exception.new('Missing required parameter: "secret"')
            end

            if password.nil?
                raise Appwrite::Exception.new('Missing required parameter: "password"')
            end

            api_path = '/account/recovery'

            api_params = {
                userId: user_id,
                secret: secret,
                password: password,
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
                response_type: Models::Token
            )
        end

        # Use this endpoint to send a 6-digit password recovery code to the user&#039;s
        # email address. Unlike
        # [createRecovery](https://appwrite.io/docs/references/cloud/client-web/account#createRecovery),
        # this method requires no redirect URL, which makes it suitable for mobile
        # and desktop apps that cannot host a recovery page. Learn more about how to
        # [complete the recovery
        # process](https://appwrite.io/docs/references/cloud/client-web/account#updateRecoveryOTP).
        # The code sent to the user&#039;s email address is valid for 15 minutes.
        #
        # Enable the **phrase** parameter to include a randomly generated security
        # phrase in both the email and the response. Showing that phrase in your app
        # lets the user confirm the email genuinely came from your request, which
        # helps protect against phishing.
        #
        #
        # @param [String] email User email.
        # @param [] phrase Toggle for security phrase. If enabled, email will be sent with a randomly generated phrase and the phrase will also be included in the response. Confirming phrases match increases the security of your authentication flow.
        #
        # @return [Token]
        def create_recovery_otp(
            email:,
            phrase: nil
        )
            if email.nil?
                raise Appwrite::Exception.new('Missing required parameter: "email"')
            end

            api_path = '/account/recovery/otp'

            api_params = {
                email: email,
                phrase: phrase,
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
                response_type: Models::Token
            )
        end

        # Use this endpoint to complete the user password recovery process using the
        # 6-digit code that was emailed by
        # [createRecoveryOTP](https://appwrite.io/docs/references/cloud/client-web/account#createRecoveryOTP).
        # Pass the token&#039;s `$id` that createRecoveryOTP returned as **tokenId**,
        # along with the **secret** code from the email and the new **password** to
        # set. If confirmed, this route will return a 200 status code, the code is
        # consumed and the user&#039;s password is updated.
        #
        # The new password must satisfy the project&#039;s enabled password policies,
        # including custom deny lists. Dictionary entries match the entire password
        # case-sensitively; personal-data terms match substrings case-insensitively.
        # Personal-data validation runs after token verification against the
        # recovered user&#039;s ID, name, email, and phone, closing the previous recovery
        # gap for profile-based checks. A rejected password leaves the existing
        # credentials unchanged and the recovery token usable.
        #
        #
        # @param [String] token_id Token ID: the `$id` of the token createRecoveryOTP returned.
        # @param [String] secret Valid recovery OTP code.
        # @param [String] password New user password. Must be between 8 and 256 chars.
        #
        # @return [Token]
        def update_recovery_otp(
            token_id:,
            secret:,
            password:
        )
            if token_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "tokenId"')
            end

            if secret.nil?
                raise Appwrite::Exception.new('Missing required parameter: "secret"')
            end

            if password.nil?
                raise Appwrite::Exception.new('Missing required parameter: "password"')
            end

            api_path = '/account/recovery/otp'

            api_params = {
                tokenId: token_id,
                secret: secret,
                password: password,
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
                response_type: Models::Token
            )
        end

        # Get the list of active sessions across different devices for the currently
        # logged in user.
        #
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [SessionList]
        def list_sessions(
            total: nil
        )
            api_path = '/account/sessions'

            api_params = {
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
                response_type: Models::SessionList
            )
        end

        # Delete all sessions from the user account and remove any sessions cookies
        # from the end client. Pass `current` as false to keep the session making the
        # request and sign out of every other session.
        #
        # @param [] current Delete the current session too. Use false to sign out of every other session while staying signed in on this one.
        #
        # @return []
        def delete_sessions(
            current: nil
        )
            api_path = '/account/sessions'

            api_params = {
                current: current,
            }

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

        # Use this endpoint to allow a new user to register an anonymous account in
        # your project. This route will also create a new session for the user. To
        # allow the new user to convert an anonymous account to a normal account, you
        # need to update its [email and
        # password](https://appwrite.io/docs/references/cloud/client-web/account#updateEmail)
        # or create an [OAuth2
        # session](https://appwrite.io/docs/references/cloud/client-web/account#CreateOAuth2Session).
        #
        #
        # @return [Session]
        def create_anonymous_session()
            api_path = '/account/sessions/anonymous'

            api_params = {}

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
                response_type: Models::Session
            )
        end

        # Allow the user to login into their account by providing a valid email and
        # password combination. This route will create a new session for the user.
        # Use the optional `duration` parameter to create a shorter session, for
        # example when the user doesn&#039;t choose &quot;remember me&quot;. It must be at least 60
        # seconds and cannot exceed the project maximum session length.
        #
        # A user is limited to 10 active sessions at a time by default. [Learn more
        # about session
        # limits](https://appwrite.io/docs/authentication-security#limits).
        #
        # @param [String] email User email.
        # @param [String] password User password. Must be at least 8 chars.
        # @param [Integer] duration Session length in seconds. Minimum is 60 seconds, and it cannot exceed the project maximum session length. Defaults to the project maximum session length.
        #
        # @return [Session]
        def create_email_password_session(
            email:,
            password:,
            duration: nil
        )
            if email.nil?
                raise Appwrite::Exception.new('Missing required parameter: "email"')
            end

            if password.nil?
                raise Appwrite::Exception.new('Missing required parameter: "password"')
            end

            api_path = '/account/sessions/email'

            api_params = {
                email: email,
                password: password,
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
                response_type: Models::Session
            )
        end

        # Allow the user to login to their account using an OpenID Connect ID token
        # obtained natively from the OAuth2 provider, for example via Google
        # Credential Manager on Android or Sign in with Apple on iOS. No browser or
        # redirect is involved: the ID token is verified against the provider&#039;s
        # published signing keys and a session is created in a single request.
        #
        # Native sign-in is switched on per provider with its nativeEnabled setting.
        # It is independent of the browser-based flow&#039;s enabled setting, which has no
        # effect on this endpoint. The token&#039;s audience must match the provider&#039;s
        # configured client ID or one of its native client IDs; tokens issued for any
        # other client ID are rejected. For Sign in with Apple, register your app&#039;s
        # bundle ID as a native client ID. For Google, the web client ID used by
        # Credential Manager is usually the configured client ID; add your Android
        # and iOS client IDs as native client IDs if your app requests tokens for
        # them.
        #
        # Pass the raw nonce used when requesting the ID token so it can be validated
        # against the token&#039;s nonce claim. When signing in with Apple, the nonce is
        # required: hash it with SHA-256 before passing it to the Apple SDK, and send
        # the raw value here - Apple tokens requested without a nonce are rejected.
        # For Google the nonce is optional: it is validated whenever the token
        # carries one, and ignored when the provider issued the token without one.
        # Apple only returns the user&#039;s name on the first authorization, and never
        # inside the ID token - capture it on the client and pass it via the name
        # parameter.
        #
        # If there is already an active session, the new session will be attached to
        # the logged-in account. If there are no active sessions, the server will
        # attempt to look for a user with the same email address as the verified
        # email received from the provider and attach the new session to the existing
        # user. If no matching user is found - the server will create a new user.
        #
        # This flow does not return provider refresh tokens. You may pass an access
        # token the provider handed your client, along with its lifetime, to store it
        # on the session - but Appwrite cannot renew it once it expires. If your app
        # needs long-lived access to provider APIs, use the browser-based OAuth2 flow
        # instead.
        #
        # A user is limited to 10 active sessions at a time by default. [Learn more
        # about session
        # limits](https://appwrite.io/docs/authentication-security#limits).
        #
        #
        # @param [IdTokenProvider] provider OAuth2 provider that issued the ID token. Currently, supported providers are: apple, google.
        # @param [String] id_token OpenID Connect ID token (JWT) obtained natively from the provider, for example via Google Credential Manager or Sign in with Apple.
        # @param [String] nonce Raw nonce used when requesting the ID token. Required for Apple, and whenever the token carries a nonce claim, which must match it. Ignored when the provider issued the token without a nonce.
        # @param [String] access_token Provider access token to store alongside the session for calling provider APIs. Never used for authentication.
        # @param [Integer] access_token_expiry Seconds until the provider access token expires, as reported by the provider. Stored so clients can tell when the stored token goes stale.
        # @param [String] name User name. Only used when creating a new user and the ID token has no name claim, such as on the first Sign in with Apple authorization.
        #
        # @return [Session]
        def create_id_token_session(
            provider:,
            id_token:,
            nonce: nil,
            access_token: nil,
            access_token_expiry: nil,
            name: nil
        )
            if provider.nil?
                raise Appwrite::Exception.new('Missing required parameter: "provider"')
            end

            if id_token.nil?
                raise Appwrite::Exception.new('Missing required parameter: "idToken"')
            end

            api_path = '/account/sessions/id-token'

            api_params = {
                provider: provider,
                idToken: id_token,
                nonce: nonce,
                accessToken: access_token,
                accessTokenExpiry: access_token_expiry,
                name: name,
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
                response_type: Models::Session
            )
        end

        # Allow the user to login into their account by providing the username and
        # password they use in the project&#039;s LDAP directory. The directory verifies
        # the password; on the first sign-in an account is created from the directory
        # entry, and on later sign-ins the name, email and phone follow the
        # directory. This endpoint requires LDAP to be configured and enabled for the
        # project. A user is limited to 10 active sessions at a time by default.
        # [Learn more about session
        # limits](https://appwrite.io/docs/authentication-security#limits).
        #
        # @param [String] username Directory username, matched against the username attribute of the project&#039;s LDAP configuration.
        # @param [String] password Directory password.
        # @param [Integer] duration Session length in seconds. Minimum is 60 seconds, and it cannot exceed the project maximum session length. Defaults to the project maximum session length.
        #
        # @return [Session]
        def create_ldap_session(
            username:,
            password:,
            duration: nil
        )
            if username.nil?
                raise Appwrite::Exception.new('Missing required parameter: "username"')
            end

            if password.nil?
                raise Appwrite::Exception.new('Missing required parameter: "password"')
            end

            api_path = '/account/sessions/ldap'

            api_params = {
                username: username,
                password: password,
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
                response_type: Models::Session
            )
        end

        #
        # @deprecated This API has been deprecated since 1.6.0. Please use `Account.createSession` instead.
        #
        # Use this endpoint to create a session from token. Provide the **userId**
        # and **secret** parameters from the successful response of authentication
        # flows initiated by token creation. For example, magic URL and phone login.
        # The **userId** can be the account&#039;s ID, or the `$id` of the token a token
        # creation method returned. A secret only works with its own token, or with
        # the account&#039;s ID.
        #
        # @param [String] user_id User ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] secret Valid verification token.
        #
        # @return [Session]
        def update_magic_url_session(
            user_id:,
            secret:
        )
            if user_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "userId"')
            end

            if secret.nil?
                raise Appwrite::Exception.new('Missing required parameter: "secret"')
            end

            api_path = '/account/sessions/magic-url'

            api_params = {
                userId: user_id,
                secret: secret,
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
                response_type: Models::Session
            )
        end

        #
        # @deprecated This API has been deprecated since 1.6.0. Please use `Account.createSession` instead.
        #
        # Use this endpoint to create a session from token. Provide the **userId**
        # and **secret** parameters from the successful response of authentication
        # flows initiated by token creation. For example, magic URL and phone login.
        # The **userId** can be the account&#039;s ID, or the `$id` of the token a token
        # creation method returned. A secret only works with its own token, or with
        # the account&#039;s ID.
        #
        # @param [String] user_id User ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] secret Valid verification token.
        #
        # @return [Session]
        def update_phone_session(
            user_id:,
            secret:
        )
            if user_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "userId"')
            end

            if secret.nil?
                raise Appwrite::Exception.new('Missing required parameter: "secret"')
            end

            api_path = '/account/sessions/phone'

            api_params = {
                userId: user_id,
                secret: secret,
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
                response_type: Models::Session
            )
        end

        # Use this endpoint to create a session from token. Provide the **tokenId**
        # and **secret** parameters from authentication flows initiated by token
        # creation: the token&#039;s `$id` from email and phone token creation, or the
        # `tokenId` and `secret` query parameters a magic URL or OAuth2 token
        # redirect adds. A secret only works with its own token. **tokenId** replaces
        # the earlier **userId** parameter, which the API still accepts in its place.
        #
        # @param [String] token_id Token ID: the `$id` of the token a token creation method returned, or the `tokenId` query parameter of a magic URL or OAuth2 token redirect.
        # @param [String] secret Secret of a token generated by login methods. For example, the `createMagicURLToken` or `createPhoneToken` methods.
        #
        # @return [Session]
        def create_session(
            token_id:,
            secret:
        )
            if token_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "tokenId"')
            end

            if secret.nil?
                raise Appwrite::Exception.new('Missing required parameter: "secret"')
            end

            api_path = '/account/sessions/token'

            api_params = {
                tokenId: token_id,
                secret: secret,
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
                response_type: Models::Session
            )
        end

        # Use this endpoint to get a logged in user&#039;s session using a Session ID.
        # Inputting &#039;current&#039; will return the current session being used.
        #
        # @param [String] session_id Session ID. Use the string &#039;current&#039; to get the current device session.
        #
        # @return [Session]
        def get_session(
            session_id:
        )
            if session_id.nil? || session_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sessionId"')
            end

            api_path = '/account/sessions/{sessionId}'
                .gsub('{sessionId}', @client.encode_path(session_id))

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
                response_type: Models::Session
            )
        end

        # Use this endpoint to extend a session&#039;s length. Extending a session is
        # useful when session expiry is short. If the session was created using an
        # OAuth provider, this endpoint refreshes the access token from the provider.
        #
        # @param [String] session_id Session ID. Use the string &#039;current&#039; to update the current device session.
        #
        # @return [Session]
        def update_session(
            session_id:
        )
            if session_id.nil? || session_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sessionId"')
            end

            api_path = '/account/sessions/{sessionId}'
                .gsub('{sessionId}', @client.encode_path(session_id))

            api_params = {}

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
                response_type: Models::Session
            )
        end

        # Logout the user. Use &#039;current&#039; as the session ID to logout on this device,
        # use a session ID to logout on another device. If you&#039;re looking to logout
        # the user on all devices, use [Delete
        # Sessions](https://appwrite.io/docs/references/cloud/client-web/account#deleteSessions)
        # instead.
        #
        # @param [String] session_id Session ID. Use the string &#039;current&#039; to delete the current device session.
        #
        # @return []
        def delete_session(
            session_id:
        )
            if session_id.nil? || session_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sessionId"')
            end

            api_path = '/account/sessions/{sessionId}'
                .gsub('{sessionId}', @client.encode_path(session_id))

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

        # Block the currently logged in user account. Behind the scene, the user
        # record is not deleted but permanently blocked from any access. To
        # completely delete a user, use the Users API instead.
        #
        #
        # @return [User]
        def update_status()
            api_path = '/account/status'

            api_params = {}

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
                response_type: Models::User
            )
        end

        # Sends the user an email with a secret key for creating a session. If the
        # email address has never been used, a **new account is created** using the
        # provided `userId`. Otherwise, the existing account keeps its own ID, and
        # the response doesn&#039;t reveal whether the address has an account. Then, the
        # user will receive an email with the one-time password. Pass the returned
        # token&#039;s `$id` as **tokenId**, with the secret, in a request to the [POST
        # /v1/account/sessions/token](https://appwrite.io/docs/references/cloud/client-web/account#createSession)
        # endpoint to complete the login process. The secret sent to the user&#039;s email
        # is valid for 15 minutes.
        #
        # A user is limited to 10 active sessions at a time by default. [Learn more
        # about session
        # limits](https://appwrite.io/docs/authentication-security#limits).
        #
        #
        # @param [String] user_id ID for a new account: if the email address has never been used, a new account is created with this ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars. If the address already has an account, it keeps its own ID. Either way, pass the returned token&#039;s `$id` as tokenId to createSession.
        # @param [String] email User email.
        # @param [] phrase Toggle for security phrase. If enabled, email will be send with a randomly generated phrase and the phrase will also be included in the response. Confirming phrases match increases the security of your authentication flow.
        #
        # @return [Token]
        def create_email_token(
            user_id:,
            email:,
            phrase: nil
        )
            if user_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "userId"')
            end

            if email.nil?
                raise Appwrite::Exception.new('Missing required parameter: "email"')
            end

            api_path = '/account/tokens/email'

            api_params = {
                userId: user_id,
                email: email,
                phrase: phrase,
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
                response_type: Models::Token
            )
        end

        # Sends the user an email with a secret key for creating a session. If the
        # email address has never been used, a new user is created with the provided
        # `userId`. Otherwise, the existing account keeps its own ID, and the
        # response doesn&#039;t reveal whether the address has an account. When the user
        # clicks the link in the email, the user is redirected back to the URL you
        # provided with the `tokenId` and `secret` values attached to the URL query
        # string. Pass them as **tokenId** and **secret** to submit a request to the
        # [POST
        # /v1/account/sessions/token](https://appwrite.io/docs/references/cloud/client-web/account#createSession)
        # endpoint to complete the login process. The link sent to the user&#039;s email
        # address is valid for 1 hour.
        #
        # A user is limited to 10 active sessions at a time by default. [Learn more
        # about session
        # limits](https://appwrite.io/docs/authentication-security#limits).
        #
        #
        # @param [String] user_id ID for a new account: if the email address has never been used, a new account is created with this ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars. If the address already has an account, it keeps its own ID. The link sent to the user carries tokenId and secret for createSession.
        # @param [String] email User email.
        # @param [String] url URL to redirect the user back to your app from the magic URL login. Only URLs from hostnames in your project platform list are allowed. This requirement helps to prevent an [open redirect](https://cheatsheetseries.owasp.org/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.html) attack against your project API.
        # @param [] phrase Toggle for security phrase. If enabled, email will be send with a randomly generated phrase and the phrase will also be included in the response. Confirming phrases match increases the security of your authentication flow.
        #
        # @return [Token]
        def create_magic_url_token(
            user_id:,
            email:,
            url: nil,
            phrase: nil
        )
            if user_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "userId"')
            end

            if email.nil?
                raise Appwrite::Exception.new('Missing required parameter: "email"')
            end

            api_path = '/account/tokens/magic-url'

            api_params = {
                userId: user_id,
                email: email,
                url: url,
                phrase: phrase,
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
                response_type: Models::Token
            )
        end

        # Allow the user to login to their account using the OAuth2 provider of their
        # choice. Each OAuth2 provider should be enabled from the Appwrite console
        # first. Use the success and failure arguments to provide a redirect URL&#039;s
        # back to your app when login is completed.
        #
        # If authentication succeeds, the `tokenId` and `secret` of a token will be
        # appended to the success URL as query parameters. Pass them as **tokenId**
        # and **secret** to the [Create
        # session](https://appwrite.io/docs/references/cloud/client-web/account#createSession)
        # endpoint to create a new session.
        #
        # If there is already an active session, the OAuth2 identity is attached to
        # the logged-in account and that session stays active until the token is
        # exchanged for a new one.
        #
        # A user is limited to 10 active sessions at a time by default. [Learn more
        # about session
        # limits](https://appwrite.io/docs/authentication-security#limits).
        #
        # @param [OAuthProvider] provider OAuth2 Provider. Currently, supported providers are: amazon, apple, appwrite, atlassian, auth0, authentik, autodesk, bird, bitbucket, bitly, box, clerk, cloudflare, dailymotion, discord, disqus, dropbox, etsy, facebook, figma, fusionauth, github, gitlab, google, huggingface, instagram, kakao, keycloak, kick, line, linear, linkedin, microsoft, naver, netlify, notion, oidc, okta, patreon, paypal, paypalSandbox, podio, railway, reddit, resend, roblox, salesforce, slack, spotify, strava, stripe, supabase, tiktok, tradeshift, tradeshiftBox, twitch, vercel, vipps, vippsSandbox, vk, webflow, wordpress, workos, x, yahoo, yammer, yandex, zoho, zoom.
        # @param [String] success URL to redirect back to your app after a successful login attempt.  Only URLs from hostnames in your project&#039;s platform list are allowed. This requirement helps to prevent an [open redirect](https://cheatsheetseries.owasp.org/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.html) attack against your project API.
        # @param [String] failure URL to redirect back to your app after a failed login attempt.  Only URLs from hostnames in your project&#039;s platform list are allowed. This requirement helps to prevent an [open redirect](https://cheatsheetseries.owasp.org/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.html) attack against your project API.
        # @param [Array] scopes A list of custom OAuth2 scopes. Check each provider internal docs for a list of supported scopes. Maximum of 100 scopes are allowed, each 4096 characters long.
        # @param [String] state An opaque value your app generates and keeps, for example in a cookie. It is returned unchanged as the `state` query parameter on the success and failure URLs, so your app can check that the sign-in it receives is one it started. Printable ASCII only (RFC 6749 Appendix A.5). Max length: 256 chars.
        #
        # @return []
        def create_o_auth2_token(
            provider:,
            success: nil,
            failure: nil,
            scopes: nil,
            state: nil
        )
            if provider.nil?
                raise Appwrite::Exception.new('Missing required parameter: "provider"')
            end

            api_path = '/account/tokens/oauth2/{provider}'
                .gsub('{provider}', @client.encode_path(provider))

            api_params = {
                success: success,
                failure: failure,
                scopes: scopes,
                state: state,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'text/html',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: "location"
            )
        end

        # Start signing in with a passkey. No email or user ID is needed: pass the
        # returned `publicKey` options to `navigator.credentials.get()` and the user
        # picks one of their passkeys. Then call [Update passkey
        # token](/docs/references/cloud/client-web/account#updatePasskeyToken) with
        # the credential to receive a token, and exchange it with [Create
        # session](/docs/references/cloud/client-web/account#createSession). The
        # challenge expires after 5 minutes.
        #
        #
        # @return [PasskeyChallenge]
        def create_passkey_token()
            api_path = '/account/tokens/passkey'

            api_params = {}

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
                response_type: Models::PasskeyChallenge
            )
        end

        # Complete a passkey sign-in started with [Create passkey
        # token](/docs/references/cloud/client-web/account#createPasskeyToken). Pass
        # the challenge ID and the JSON form of the credential returned by
        # `navigator.credentials.get()`, for example `credential.toJSON()`. The
        # returned token includes its secret and expires after 1 minute: exchange it
        # for a session with [Create
        # session](/docs/references/cloud/client-web/account#createSession). Passkeys
        # require user verification, so the session also satisfies MFA. Each
        # challenge can only be used once.
        #
        # @param [String] challenge_id Challenge ID returned by createPasskeyToken.
        # @param [Hash] credential Authentication credential returned by the authenticator, in the JSON form produced by `PublicKeyCredential.toJSON()`.
        #
        # @return [TokenSecret]
        def update_passkey_token(
            challenge_id:,
            credential:
        )
            if challenge_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "challengeId"')
            end

            if credential.nil?
                raise Appwrite::Exception.new('Missing required parameter: "credential"')
            end

            api_path = '/account/tokens/passkey'

            api_params = {
                challengeId: challenge_id,
                credential: credential,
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
                response_type: Models::TokenSecret
            )
        end

        # Sends the user an SMS with a secret key for creating a session. If the
        # phone number has never been used, a new user is created with the provided
        # `userId`. Otherwise, the existing account keeps its own ID, and the
        # response doesn&#039;t reveal whether the number has an account. Pass the
        # returned token&#039;s `$id` as **tokenId**, with the secret, in a request to the
        # [POST
        # /v1/account/sessions/token](https://appwrite.io/docs/references/cloud/client-web/account#createSession)
        # endpoint to complete the login process. The secret sent to the user&#039;s phone
        # is valid for 15 minutes.
        #
        # A user is limited to 10 active sessions at a time by default. [Learn more
        # about session
        # limits](https://appwrite.io/docs/authentication-security#limits).
        #
        # @param [String] user_id ID for a new account: if the phone number has never been used, a new account is created with this ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars. If the number already has an account, it keeps its own ID. Either way, pass the returned token&#039;s `$id` as tokenId to createSession.
        # @param [String] phone Phone number. Format this number with a leading &#039;+&#039; and a country code, e.g., +16175551212.
        #
        # @return [Token]
        def create_phone_token(
            user_id:,
            phone:
        )
            if user_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "userId"')
            end

            if phone.nil?
                raise Appwrite::Exception.new('Missing required parameter: "phone"')
            end

            api_path = '/account/tokens/phone'

            api_params = {
                userId: user_id,
                phone: phone,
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
                response_type: Models::Token
            )
        end

        # Start signing in on this device by approving the sign-in from another
        # device where the user is already signed in. Show the returned `url` as a QR
        # code, for example with the [QR code
        # avatar](/docs/references/cloud/client-web/avatars#getQR), and keep the
        # returned `secret` on this device. The signed-in device scans the code,
        # reads the request with [Get QR
        # token](/docs/references/cloud/client-web/account#getQRToken) and approves
        # or rejects it with [Update QR token
        # status](/docs/references/cloud/client-web/account#updateQRTokenStatus).
        # Meanwhile, poll [Get QR token
        # status](/docs/references/cloud/client-web/account#getQRTokenStatus) with
        # the token ID and secret, or subscribe to the `qrTokens.{tokenId}`
        # [Realtime](/docs/apis/realtime) channel. Once the status is `approved`,
        # exchange the token ID and secret for a session with [Create
        # session](/docs/references/cloud/client-web/account#createSession). The
        # token expires after 5 minutes.
        #
        # @param [String] url URL the QR code opens on the signed-in device. The token ID is added to it as the `tokenId` query parameter. Only URLs from hostnames in your project platform list are allowed. This requirement helps to prevent an [open redirect](https://cheatsheetseries.owasp.org/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.html) attack against your project API.
        # @param [] phrase Toggle for security phrase. If enabled, a randomly generated phrase is included in the response and shown to the user who approves the sign-in. Confirming phrases match increases the security of your authentication flow.
        #
        # @return [QrToken]
        def create_qr_token(
            url:,
            phrase: nil
        )
            if url.nil?
                raise Appwrite::Exception.new('Missing required parameter: "url"')
            end

            api_path = '/account/tokens/qr'

            api_params = {
                url: url,
                phrase: phrase,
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
                response_type: Models::QrToken
            )
        end

        # Get a QR token by its unique ID, as the signed-in user who scanned its QR
        # code. The response describes the device asking to be signed in, its IP,
        # country, browser and operating system, and the security phrase if one was
        # requested. Show these to the user before they approve or reject the sign-in
        # with [Update QR token
        # status](/docs/references/cloud/client-web/account#updateQRTokenStatus). The
        # secret is never included.
        #
        # @param [String] token_id QR token ID, the `tokenId` query parameter of the scanned URL.
        #
        # @return [QrToken]
        def get_qr_token(
            token_id:
        )
            if token_id.nil? || token_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tokenId"')
            end

            api_path = '/account/tokens/qr/{tokenId}'
                .gsub('{tokenId}', @client.encode_path(token_id))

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
                response_type: Models::QrToken
            )
        end

        # Get the status of a QR token from the device that created it, using the
        # token ID and the secret returned by [Create QR
        # token](/docs/references/cloud/client-web/account#createQRToken). Poll this
        # endpoint every few seconds while the QR code is shown, or subscribe to the
        # `qrTokens.{tokenId}` [Realtime](/docs/apis/realtime) channel and call it
        # once after each time you connect, to catch a decision made before you were
        # listening. The status is `pending` until the signed-in user decides, then
        # `approved` or `rejected`, and `expired` if nobody decided in time. Once it
        # is `approved`, the response includes the ID of the user who approved, and
        # the token ID and secret can be exchanged for a session with [Create
        # session](/docs/references/cloud/client-web/account#createSession).
        #
        # @param [String] token_id QR token ID.
        # @param [String] secret QR token secret, returned when the token was created.
        #
        # @return [QrTokenApproval]
        def get_qr_token_status(
            token_id:,
            secret:
        )
            if token_id.nil? || token_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tokenId"')
            end

            if secret.nil?
                raise Appwrite::Exception.new('Missing required parameter: "secret"')
            end

            api_path = '/account/tokens/qr/{tokenId}/status'
                .gsub('{tokenId}', @client.encode_path(token_id))

            api_params = {
                secret: secret,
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
                response_type: Models::QrTokenApproval
            )
        end

        # Approve or reject a QR token as the signed-in user. Approving lets the
        # device that created the token sign in as this user: it exchanges the token
        # ID and its secret for a session with [Create
        # session](/docs/references/cloud/client-web/account#createSession). If the
        # user has MFA enabled, they can only approve from a session that completed
        # it, and the new session does not ask for a second factor again. Only a
        # pending token that has not expired can be updated, and the first decision
        # is final. Before approving, show the user the device details from [Get QR
        # token](/docs/references/cloud/client-web/account#getQRToken).
        #
        # @param [String] token_id QR token ID, the `tokenId` query parameter of the scanned URL.
        # @param [QRTokenStatus] status New status of the QR token. Can be one of: approved, rejected.
        #
        # @return [QrToken]
        def update_qr_token_status(
            token_id:,
            status:
        )
            if token_id.nil? || token_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tokenId"')
            end

            if status.nil?
                raise Appwrite::Exception.new('Missing required parameter: "status"')
            end

            api_path = '/account/tokens/qr/{tokenId}/status'
                .gsub('{tokenId}', @client.encode_path(token_id))

            api_params = {
                status: status,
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
                response_type: Models::QrToken
            )
        end

        # Use this endpoint to send a verification message to your user email address
        # to confirm they are the valid owners of that address. Both the **userId**
        # and **secret** arguments will be passed as query parameters to the URL you
        # have provided to be attached to the verification email. The provided URL
        # should redirect the user back to your app and allow you to complete the
        # verification process by verifying both the **userId** and **secret**
        # parameters. Learn more about how to [complete the verification
        # process](https://appwrite.io/docs/references/cloud/client-web/account#updateVerification).
        # The verification link sent to the user&#039;s email address is valid for 1 hour.
        #
        # Please note that in order to avoid a [Redirect
        # Attack](https://github.com/OWASP/CheatSheetSeries/blob/master/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.md),
        # the only valid redirect URLs are the ones from domains you have set when
        # adding your platforms in the console interface.
        #
        #
        # @param [String] url URL to redirect the user back to your app from the verification email. Only URLs from hostnames in your project platform list are allowed. This requirement helps to prevent an [open redirect](https://cheatsheetseries.owasp.org/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.html) attack against your project API.
        #
        # @return [Token]
        def create_email_verification(
            url:
        )
            if url.nil?
                raise Appwrite::Exception.new('Missing required parameter: "url"')
            end

            api_path = '/account/verifications/email'

            api_params = {
                url: url,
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
                response_type: Models::Token
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `Account.createEmailVerification` instead.
        #
        # Use this endpoint to send a verification message to your user email address
        # to confirm they are the valid owners of that address. Both the **userId**
        # and **secret** arguments will be passed as query parameters to the URL you
        # have provided to be attached to the verification email. The provided URL
        # should redirect the user back to your app and allow you to complete the
        # verification process by verifying both the **userId** and **secret**
        # parameters. Learn more about how to [complete the verification
        # process](https://appwrite.io/docs/references/cloud/client-web/account#updateVerification).
        # The verification link sent to the user&#039;s email address is valid for 1 hour.
        #
        # Please note that in order to avoid a [Redirect
        # Attack](https://github.com/OWASP/CheatSheetSeries/blob/master/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.md),
        # the only valid redirect URLs are the ones from domains you have set when
        # adding your platforms in the console interface.
        #
        #
        # @param [String] url URL to redirect the user back to your app from the verification email. Only URLs from hostnames in your project platform list are allowed. This requirement helps to prevent an [open redirect](https://cheatsheetseries.owasp.org/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.html) attack against your project API.
        #
        # @return [Token]
        def create_verification(
            url:
        )
            if url.nil?
                raise Appwrite::Exception.new('Missing required parameter: "url"')
            end

            api_path = '/account/verifications/email'

            api_params = {
                url: url,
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
                response_type: Models::Token
            )
        end

        # Use this endpoint to complete the user email verification process. Use both
        # the **userId** and **secret** parameters that were attached to your app URL
        # to verify the user email ownership. If confirmed this route will return a
        # 200 status code.
        #
        # @param [String] user_id User ID.
        # @param [String] secret Valid verification token.
        #
        # @return [Token]
        def update_email_verification(
            user_id:,
            secret:
        )
            if user_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "userId"')
            end

            if secret.nil?
                raise Appwrite::Exception.new('Missing required parameter: "secret"')
            end

            api_path = '/account/verifications/email'

            api_params = {
                userId: user_id,
                secret: secret,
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
                response_type: Models::Token
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `Account.updateEmailVerification` instead.
        #
        # Use this endpoint to complete the user email verification process. Use both
        # the **userId** and **secret** parameters that were attached to your app URL
        # to verify the user email ownership. If confirmed this route will return a
        # 200 status code.
        #
        # @param [String] user_id User ID.
        # @param [String] secret Valid verification token.
        #
        # @return [Token]
        def update_verification(
            user_id:,
            secret:
        )
            if user_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "userId"')
            end

            if secret.nil?
                raise Appwrite::Exception.new('Missing required parameter: "secret"')
            end

            api_path = '/account/verifications/email'

            api_params = {
                userId: user_id,
                secret: secret,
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
                response_type: Models::Token
            )
        end

        # Use this endpoint to send a 6-digit verification code to the currently
        # logged in user&#039;s email address. Unlike
        # [createEmailVerification](https://appwrite.io/docs/references/cloud/client-web/account#createEmailVerification),
        # this method requires no redirect URL, which makes it suitable for mobile
        # and desktop apps that cannot host a verification page. Learn more about how
        # to [complete the verification
        # process](https://appwrite.io/docs/references/cloud/client-web/account#updateEmailVerificationOTP).
        # The code sent to the user&#039;s email address is valid for 15 minutes.
        #
        # Enable the **phrase** parameter to include a randomly generated security
        # phrase in both the email and the response. Showing that phrase in your app
        # lets the user confirm the email genuinely came from your request, which
        # helps protect against phishing.
        #
        #
        # @param [] phrase Toggle for security phrase. If enabled, email will be sent with a randomly generated phrase and the phrase will also be included in the response. Confirming phrases match increases the security of your authentication flow.
        #
        # @return [Token]
        def create_email_verification_otp(
            phrase: nil
        )
            api_path = '/account/verifications/email/otp'

            api_params = {
                phrase: phrase,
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
                response_type: Models::Token
            )
        end

        # Use this endpoint to complete the user email verification process using the
        # 6-digit code that was emailed by
        # [createEmailVerificationOTP](https://appwrite.io/docs/references/cloud/client-web/account#createEmailVerificationOTP).
        # Pass the **userId** of the user being verified along with the **secret**
        # code from the email. If confirmed, this route will return a 200 status code
        # and the code is consumed.
        #
        #
        # @param [String] user_id User ID.
        # @param [String] secret Valid verification OTP code.
        #
        # @return [Token]
        def update_email_verification_otp(
            user_id:,
            secret:
        )
            if user_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "userId"')
            end

            if secret.nil?
                raise Appwrite::Exception.new('Missing required parameter: "secret"')
            end

            api_path = '/account/verifications/email/otp'

            api_params = {
                userId: user_id,
                secret: secret,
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
                response_type: Models::Token
            )
        end

        # Use this endpoint to send a verification SMS to the currently logged in
        # user. This endpoint is meant for use after updating a user&#039;s phone number
        # using the
        # [accountUpdatePhone](https://appwrite.io/docs/references/cloud/client-web/account#updatePhone)
        # endpoint. Learn more about how to [complete the verification
        # process](https://appwrite.io/docs/references/cloud/client-web/account#updatePhoneVerification).
        # The verification code sent to the user&#039;s phone number is valid for 1 hour.
        #
        #
        # @return [Token]
        def create_phone_verification()
            api_path = '/account/verifications/phone'

            api_params = {}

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
                response_type: Models::Token
            )
        end

        # Use this endpoint to complete the user phone verification process. Use the
        # **userId** and **secret** that were sent to your user&#039;s phone number to
        # verify the user email ownership. If confirmed this route will return a 200
        # status code.
        #
        # @param [String] user_id User ID.
        # @param [String] secret Valid verification token.
        #
        # @return [Token]
        def update_phone_verification(
            user_id:,
            secret:
        )
            if user_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "userId"')
            end

            if secret.nil?
                raise Appwrite::Exception.new('Missing required parameter: "secret"')
            end

            api_path = '/account/verifications/phone'

            api_params = {
                userId: user_id,
                secret: secret,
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
                response_type: Models::Token
            )
        end
    end
end
