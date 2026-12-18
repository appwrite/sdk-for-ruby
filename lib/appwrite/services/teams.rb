# frozen_string_literal: true

module Appwrite
    class Teams < Service
        def initialize(client)
            @client = client
        end

        # Get a list of all the teams in which the current user is a member. You can
        # use the parameters to filter your results.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: name, total, billingPlan
        # @param [String] search Search term to filter your list results. Max length: 256 chars.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [TeamList]
        def list(
            queries: nil,
            search: nil,
            total: nil
        )
            api_path = '/teams'

            api_params = {
                queries: queries,
                search: search,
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
                response_type: Models::TeamList
            )
        end

        # Create a new team. The user who creates the team will automatically be
        # assigned as the owner of the team. Only the users with the owner role can
        # invite new members, add new owners and delete or update the team.
        #
        # @param [String] team_id Team ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] name Team name. Max length: 128 chars.
        # @param [Array] roles Array of strings. Use this param to set the roles in the team for the user who created it. The default role is **owner**. A role can be any string. Learn more about [roles and permissions](https://appwrite.io/docs/permissions). Maximum of 100 roles are allowed, each 81 characters long.
        #
        # @return [Team]
        def create(
            team_id:,
            name:,
            roles: nil
        )
            if team_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            api_path = '/teams'

            api_params = {
                teamId: team_id,
                name: name,
                roles: roles,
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
                response_type: Models::Team
            )
        end

        # Get a team by its ID. All team members have read access for this resource.
        #
        # @param [String] team_id Team ID.
        #
        # @return [Team]
        def get(
            team_id:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            api_path = '/teams/{teamId}'
                .gsub('{teamId}', @client.encode_path(team_id))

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
                response_type: Models::Team
            )
        end

        # Update the team&#039;s name by its unique ID.
        #
        # @param [String] team_id Team ID.
        # @param [String] name New team name. Max length: 128 chars.
        #
        # @return [Team]
        def update_name(
            team_id:,
            name:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            api_path = '/teams/{teamId}'
                .gsub('{teamId}', @client.encode_path(team_id))

            api_params = {
                name: name,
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
                response_type: Models::Team
            )
        end

        # Delete a team using its ID. Only team members with the owner role can
        # delete the team.
        #
        # @param [String] team_id Team ID.
        #
        # @return []
        def delete(
            team_id:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            api_path = '/teams/{teamId}'
                .gsub('{teamId}', @client.encode_path(team_id))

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

        # List app installations on a team. Any team member can read installations.
        #
        # @param [String] team_id Team ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [AppInstallationList]
        def list_installations(
            team_id:,
            queries: nil,
            total: nil
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            api_path = '/teams/{teamId}/installations'
                .gsub('{teamId}', @client.encode_path(team_id))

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
                response_type: Models::AppInstallationList
            )
        end

        # Install an app on a team. When authenticated as a user, only team members
        # with the owner role can install apps. Requests using an API key or in admin
        # mode can install apps on any team. The installation is granted the scopes
        # the app currently requests.
        #
        # @param [String] team_id Team ID.
        # @param [String] app_id Application unique ID.
        # @param [String] authorization_details Authorization details granted to the installation as a JSON array of objects, each with a `type` and app-defined fields. The Appwrite Console stores authorized project IDs here.
        #
        # @return [AppInstallation]
        def create_installation(
            team_id:,
            app_id:,
            authorization_details: nil
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if app_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "appId"')
            end

            api_path = '/teams/{teamId}/installations'
                .gsub('{teamId}', @client.encode_path(team_id))

            api_params = {
                appId: app_id,
                authorizationDetails: authorization_details,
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
                response_type: Models::AppInstallation
            )
        end

        # Get an app installation on a team by its unique ID. Any team member can
        # read installations.
        #
        # @param [String] team_id Team ID.
        # @param [String] installation_id Installation unique ID.
        #
        # @return [AppInstallation]
        def get_installation(
            team_id:,
            installation_id:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if installation_id.nil? || installation_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "installationId"')
            end

            api_path = '/teams/{teamId}/installations/{installationId}'
                .gsub('{teamId}', @client.encode_path(team_id))
                .gsub('{installationId}', @client.encode_path(installation_id))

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
                response_type: Models::AppInstallation
            )
        end

        # Update an app installation on a team. Only team members with the owner role
        # can update installations. The installation&#039;s granted scopes are refreshed
        # to the scopes the app currently requests; previously issued installation
        # access tokens are revoked.
        #
        # @param [String] team_id Team ID.
        # @param [String] installation_id Installation unique ID.
        # @param [String] authorization_details Authorization details granted to the installation as a JSON array of objects, each with a `type` and app-defined fields. Omit to keep the current value.
        #
        # @return [AppInstallation]
        def update_installation(
            team_id:,
            installation_id:,
            authorization_details: nil
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if installation_id.nil? || installation_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "installationId"')
            end

            api_path = '/teams/{teamId}/installations/{installationId}'
                .gsub('{teamId}', @client.encode_path(team_id))
                .gsub('{installationId}', @client.encode_path(installation_id))

            api_params = {
                authorizationDetails: authorization_details,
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
                response_type: Models::AppInstallation
            )
        end

        # Uninstall an app from a team by its installation ID. Only team members with
        # the owner role can remove installations. Previously issued installation
        # access tokens are revoked.
        #
        # @param [String] team_id Team ID.
        # @param [String] installation_id Installation unique ID.
        #
        # @return []
        def delete_installation(
            team_id:,
            installation_id:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if installation_id.nil? || installation_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "installationId"')
            end

            api_path = '/teams/{teamId}/installations/{installationId}'
                .gsub('{teamId}', @client.encode_path(team_id))
                .gsub('{installationId}', @client.encode_path(installation_id))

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

        # Use this endpoint to list a team&#039;s members using the team&#039;s ID. All team
        # members have read access to this endpoint. Hide sensitive attributes from
        # the response by toggling membership privacy in the Console.
        #
        # @param [String] team_id Team ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: userId, teamId, invited, joined, confirm, roles
        # @param [String] search Search term to filter your list results. Max length: 256 chars.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [MembershipList]
        def list_memberships(
            team_id:,
            queries: nil,
            search: nil,
            total: nil
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            api_path = '/teams/{teamId}/memberships'
                .gsub('{teamId}', @client.encode_path(team_id))

            api_params = {
                queries: queries,
                search: search,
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

        # Invite a new member to join your team. Provide an ID for existing users, or
        # invite unregistered users using an email or phone number. If initiated from
        # a Client SDK, Appwrite will send an email or sms with a link to join the
        # team to the invited user, and an account will be created for them if one
        # doesn&#039;t exist. If initiated from a Server SDK, the new member will be added
        # automatically to the team.
        #
        # You only need to provide one of a user ID, email, or phone number. Appwrite
        # will prioritize accepting the user ID &gt; email &gt; phone number if you provide
        # more than one of these parameters.
        #
        # Use the `url` parameter to redirect the user from the invitation email to
        # your app. After the user is redirected, use the [Update Team Membership
        # Status](https://appwrite.io/docs/references/cloud/client-web/teams#updateMembershipStatus)
        # endpoint to allow the user to accept the invitation to the team.
        #
        # Please note that to avoid a [Redirect
        # Attack](https://github.com/OWASP/CheatSheetSeries/blob/master/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.md)
        # Appwrite will accept the only redirect URLs under the domains you have
        # added as a platform on the Appwrite Console.
        #
        #
        # @param [String] team_id Team ID.
        # @param [Array] roles Array of strings. Use this param to set the user roles in the team. A role can be any string. Learn more about [roles and permissions](https://appwrite.io/docs/permissions). Maximum of 100 roles are allowed, each 81 characters long.
        # @param [String] email Email of the new team member.
        # @param [String] user_id ID of the user to be added to a team.
        # @param [String] phone Phone number. Format this number with a leading &#039;+&#039; and a country code, e.g., +16175551212.
        # @param [String] url URL to redirect the user back to your app from the invitation email. This parameter is not required when an API key is supplied. Only URLs from hostnames in your project platform list are allowed. This requirement helps to prevent an [open redirect](https://cheatsheetseries.owasp.org/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.html) attack against your project API.
        # @param [String] name Name of the new team member. Max length: 128 chars.
        # @param [String] membership_id Membership ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        #
        # @return [Membership]
        def create_membership(
            team_id:,
            roles:,
            email: nil,
            user_id: nil,
            phone: nil,
            url: nil,
            name: nil,
            membership_id: nil
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if roles.nil?
                raise Appwrite::Exception.new('Missing required parameter: "roles"')
            end

            api_path = '/teams/{teamId}/memberships'
                .gsub('{teamId}', @client.encode_path(team_id))

            api_params = {
                email: email,
                userId: user_id,
                phone: phone,
                roles: roles,
                url: url,
                name: name,
                membershipId: membership_id,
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
                response_type: Models::Membership
            )
        end

        # Get a team member by the membership unique id. All team members have read
        # access for this resource. Hide sensitive attributes from the response by
        # toggling membership privacy in the Console.
        #
        # @param [String] team_id Team ID.
        # @param [String] membership_id Membership ID.
        #
        # @return [Membership]
        def get_membership(
            team_id:,
            membership_id:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if membership_id.nil? || membership_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "membershipId"')
            end

            api_path = '/teams/{teamId}/memberships/{membershipId}'
                .gsub('{teamId}', @client.encode_path(team_id))
                .gsub('{membershipId}', @client.encode_path(membership_id))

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
                response_type: Models::Membership
            )
        end

        # Modify the roles of a team member. Only team members with the owner role
        # have access to this endpoint. Learn more about [roles and
        # permissions](https://appwrite.io/docs/permissions).
        #
        #
        # @param [String] team_id Team ID.
        # @param [String] membership_id Membership ID.
        # @param [Array] roles An array of strings. Use this param to set the user&#039;s roles in the team. A role can be any string. Learn more about [roles and permissions](https://appwrite.io/docs/permissions). Maximum of 100 roles are allowed, each 81 characters long.
        #
        # @return [Membership]
        def update_membership(
            team_id:,
            membership_id:,
            roles:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if membership_id.nil? || membership_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "membershipId"')
            end

            if roles.nil?
                raise Appwrite::Exception.new('Missing required parameter: "roles"')
            end

            api_path = '/teams/{teamId}/memberships/{membershipId}'
                .gsub('{teamId}', @client.encode_path(team_id))
                .gsub('{membershipId}', @client.encode_path(membership_id))

            api_params = {
                roles: roles,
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
                response_type: Models::Membership
            )
        end

        # This endpoint allows a user to leave a team or for a team owner to delete
        # the membership of any other team member. You can also use this endpoint to
        # delete a user membership even if it is not accepted.
        #
        # @param [String] team_id Team ID.
        # @param [String] membership_id Membership ID.
        #
        # @return []
        def delete_membership(
            team_id:,
            membership_id:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if membership_id.nil? || membership_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "membershipId"')
            end

            api_path = '/teams/{teamId}/memberships/{membershipId}'
                .gsub('{teamId}', @client.encode_path(team_id))
                .gsub('{membershipId}', @client.encode_path(membership_id))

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

        # Use this endpoint to allow a user to accept an invitation to join a team
        # after being redirected back to your app from the invitation email received
        # by the user.
        #
        # If the request is successful, a session for the user is automatically
        # created.
        #
        #
        # @param [String] team_id Team ID.
        # @param [String] membership_id Membership ID.
        # @param [String] user_id User ID.
        # @param [String] secret Secret key.
        #
        # @return [Membership]
        def update_membership_status(
            team_id:,
            membership_id:,
            user_id:,
            secret:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if membership_id.nil? || membership_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "membershipId"')
            end

            if user_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "userId"')
            end

            if secret.nil?
                raise Appwrite::Exception.new('Missing required parameter: "secret"')
            end

            api_path = '/teams/{teamId}/memberships/{membershipId}/status'
                .gsub('{teamId}', @client.encode_path(team_id))
                .gsub('{membershipId}', @client.encode_path(membership_id))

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
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Membership
            )
        end

        # Get the team&#039;s shared preferences by its unique ID. If a preference doesn&#039;t
        # need to be shared by all team members, prefer storing them in [user
        # preferences](https://appwrite.io/docs/references/cloud/client-web/account#getPrefs).
        #
        # @param [String] team_id Team ID.
        #
        # @return [Preferences]
        def get_prefs(
            team_id:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            api_path = '/teams/{teamId}/prefs'
                .gsub('{teamId}', @client.encode_path(team_id))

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

        # Update the team&#039;s preferences by its unique ID. The object you pass is
        # stored as is and replaces any previous value. The maximum allowed prefs
        # size is 64kB and throws an error if exceeded.
        #
        # @param [String] team_id Team ID.
        # @param [Hash] prefs Prefs key-value JSON object.
        #
        # @return [Preferences]
        def update_prefs(
            team_id:,
            prefs:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if prefs.nil?
                raise Appwrite::Exception.new('Missing required parameter: "prefs"')
            end

            api_path = '/teams/{teamId}/prefs'
                .gsub('{teamId}', @client.encode_path(team_id))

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

        # List the domains a team claimed for single sign-on, with their verification
        # status and the TXT record that proves each one.
        #
        # @param [String] team_id Team ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: domain, status
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [SsoDomainList]
        def list_sso_domains(
            team_id:,
            queries: nil,
            total: nil
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            api_path = '/teams/{teamId}/sso/domains'
                .gsub('{teamId}', @client.encode_path(team_id))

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
                response_type: Models::SsoDomainList
            )
        end

        # Claim a domain for the team&#039;s single sign-on. Prove the team owns it by
        # adding the TXT record the response names (`recordName` holding
        # `recordValue`), then verify it with `updateSSODomainStatus`. The team&#039;s
        # identity providers sign in only emails on its verified domains.
        #
        # @param [String] team_id Team ID.
        # @param [String] domain Domain, for example `example.com`.
        #
        # @return [SsoDomain]
        def create_sso_domain(
            team_id:,
            domain:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if domain.nil?
                raise Appwrite::Exception.new('Missing required parameter: "domain"')
            end

            api_path = '/teams/{teamId}/sso/domains'
                .gsub('{teamId}', @client.encode_path(team_id))

            api_params = {
                domain: domain,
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
                response_type: Models::SsoDomain
            )
        end

        # Get one of a team&#039;s SSO domains, with its verification status and the TXT
        # record that proves it.
        #
        # @param [String] team_id Team ID.
        # @param [String] domain_id Domain ID.
        #
        # @return [SsoDomain]
        def get_sso_domain(
            team_id:,
            domain_id:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if domain_id.nil? || domain_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "domainId"')
            end

            api_path = '/teams/{teamId}/sso/domains/{domainId}'
                .gsub('{teamId}', @client.encode_path(team_id))
                .gsub('{domainId}', @client.encode_path(domain_id))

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
                response_type: Models::SsoDomain
            )
        end

        # Release one of a team&#039;s SSO domains. The team&#039;s identity providers stop
        # signing in emails on it; people who already joined stay members.
        #
        # @param [String] team_id Team ID.
        # @param [String] domain_id Domain ID.
        #
        # @return []
        def delete_sso_domain(
            team_id:,
            domain_id:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if domain_id.nil? || domain_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "domainId"')
            end

            api_path = '/teams/{teamId}/sso/domains/{domainId}'
                .gsub('{teamId}', @client.encode_path(team_id))
                .gsub('{domainId}', @client.encode_path(domain_id))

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

        # Verify a team&#039;s SSO domain: checks the TXT record the domain names
        # (`recordName` holding `recordValue`), and marks the domain verified when it
        # is there.
        #
        # @param [String] team_id Team ID.
        # @param [String] domain_id Domain ID.
        #
        # @return [SsoDomain]
        def update_sso_domain_status(
            team_id:,
            domain_id:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if domain_id.nil? || domain_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "domainId"')
            end

            api_path = '/teams/{teamId}/sso/domains/{domainId}/status'
                .gsub('{teamId}', @client.encode_path(team_id))
                .gsub('{domainId}', @client.encode_path(domain_id))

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
                response_type: Models::SsoDomain
            )
        end

        # List the team&#039;s identity providers for single sign-on. Client secrets are
        # never returned.
        #
        # @param [String] team_id Team ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: name, type, enabled
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [SsoProviderList]
        def list_sso_providers(
            team_id:,
            queries: nil,
            total: nil
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            api_path = '/teams/{teamId}/sso/providers'
                .gsub('{teamId}', @client.encode_path(team_id))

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
                response_type: Models::SsoProviderList
            )
        end

        # Connect an OpenID Connect identity provider to the team for single sign-on.
        # People with an email on one of the team&#039;s verified SSO domains sign in
        # through it and join the team with its roles. Pass the discovery URL; the
        # authorization, token and user info URLs override what it publishes. Only
        # team owners can connect identity providers.
        #
        # @param [String] team_id Team ID.
        # @param [String] name Name people see when they choose how to sign in, for example `Okta`.
        # @param [Array] roles Roles people get when they join the team through this identity provider, for example `[&quot;developer&quot;]`. At least one is required.
        # @param [String] client_id Client ID of the application registered at the identity provider.
        # @param [String] client_secret Client secret of that application.
        # @param [String] well_known_url OpenID Connect discovery URL, for example `https://example.okta.com/.well-known/openid-configuration`.
        # @param [String] authorization_url Authorization endpoint. Required without a discovery URL.
        # @param [String] token_url Token endpoint. Required without a discovery URL.
        # @param [String] user_info_url User info endpoint. Required without a discovery URL.
        # @param [] enabled Whether people can sign in through the identity provider.
        #
        # @return [SsoProvider]
        def create_oidc_sso_provider(
            team_id:,
            name:,
            roles:,
            client_id:,
            client_secret:,
            well_known_url: nil,
            authorization_url: nil,
            token_url: nil,
            user_info_url: nil,
            enabled: nil
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if roles.nil?
                raise Appwrite::Exception.new('Missing required parameter: "roles"')
            end

            if client_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "clientId"')
            end

            if client_secret.nil?
                raise Appwrite::Exception.new('Missing required parameter: "clientSecret"')
            end

            api_path = '/teams/{teamId}/sso/providers/oidc'
                .gsub('{teamId}', @client.encode_path(team_id))

            api_params = {
                name: name,
                roles: roles,
                clientId: client_id,
                clientSecret: client_secret,
                wellKnownURL: well_known_url,
                authorizationURL: authorization_url,
                tokenURL: token_url,
                userInfoURL: user_info_url,
                enabled: enabled,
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
                response_type: Models::SsoProvider
            )
        end

        # Update one of the team&#039;s OpenID Connect identity providers. Omit the client
        # secret to keep the stored one. Only team owners can change identity
        # providers.
        #
        # @param [String] team_id Team ID.
        # @param [String] provider_id Identity provider ID.
        # @param [String] name Name people see when they choose how to sign in.
        # @param [Array] roles Roles people get when they join the team through this identity provider. At least one is required.
        # @param [String] client_id Client ID of the application registered at the identity provider.
        # @param [String] client_secret Client secret of that application. Omit to keep the stored one.
        # @param [String] well_known_url OpenID Connect discovery URL.
        # @param [String] authorization_url Authorization endpoint. Required without a discovery URL.
        # @param [String] token_url Token endpoint. Required without a discovery URL.
        # @param [String] user_info_url User info endpoint. Required without a discovery URL.
        # @param [] enabled Whether people can sign in through the identity provider.
        #
        # @return [SsoProvider]
        def update_oidc_sso_provider(
            team_id:,
            provider_id:,
            name:,
            roles:,
            client_id:,
            client_secret: nil,
            well_known_url: nil,
            authorization_url: nil,
            token_url: nil,
            user_info_url: nil,
            enabled: nil
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if provider_id.nil? || provider_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "providerId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if roles.nil?
                raise Appwrite::Exception.new('Missing required parameter: "roles"')
            end

            if client_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "clientId"')
            end

            api_path = '/teams/{teamId}/sso/providers/oidc/{providerId}'
                .gsub('{teamId}', @client.encode_path(team_id))
                .gsub('{providerId}', @client.encode_path(provider_id))

            api_params = {
                name: name,
                roles: roles,
                clientId: client_id,
                clientSecret: client_secret,
                wellKnownURL: well_known_url,
                authorizationURL: authorization_url,
                tokenURL: token_url,
                userInfoURL: user_info_url,
                enabled: enabled,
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
                response_type: Models::SsoProvider
            )
        end

        # Get one of the team&#039;s identity providers for single sign-on. The client
        # secret is never returned.
        #
        # @param [String] team_id Team ID.
        # @param [String] provider_id Identity provider ID.
        #
        # @return [SsoProvider]
        def get_sso_provider(
            team_id:,
            provider_id:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if provider_id.nil? || provider_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "providerId"')
            end

            api_path = '/teams/{teamId}/sso/providers/{providerId}'
                .gsub('{teamId}', @client.encode_path(team_id))
                .gsub('{providerId}', @client.encode_path(provider_id))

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
                response_type: Models::SsoProvider
            )
        end

        # Disconnect one of the team&#039;s identity providers. People who joined through
        # it stay members.
        #
        # @param [String] team_id Team ID.
        # @param [String] provider_id Identity provider ID.
        #
        # @return []
        def delete_sso_provider(
            team_id:,
            provider_id:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if provider_id.nil? || provider_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "providerId"')
            end

            api_path = '/teams/{teamId}/sso/providers/{providerId}'
                .gsub('{teamId}', @client.encode_path(team_id))
                .gsub('{providerId}', @client.encode_path(provider_id))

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

        # Require single sign-on for a team, or stop requiring it. While required,
        # members with an email on the team&#039;s verified domains can reach the team
        # only on a session from single sign-on. Owners are never required: they can
        # always sign in with any method, so a broken identity provider cannot lock
        # the team out. Requiring it needs a verified domain and an enabled identity
        # provider.
        #
        # @param [String] team_id Team ID.
        # @param [] required Whether members on the team&#039;s verified domains must reach it through single sign-on. Owners are exempt and can always sign in with any method.
        #
        # @return [Team]
        def update_sso_required(
            team_id:,
            required:
        )
            if team_id.nil? || team_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "teamId"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/teams/{teamId}/sso/required'
                .gsub('{teamId}', @client.encode_path(team_id))

            api_params = {
                required: required,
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
                response_type: Models::Team
            )
        end
    end
end
