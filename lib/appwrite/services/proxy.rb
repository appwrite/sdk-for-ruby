# frozen_string_literal: true

module Appwrite
    class Proxy < Service
        def initialize(client)
            @client = client
        end

        # Create a new CDN cache invalidation for a domain. Executes a hard purge of
        # cached content.
        #
        # Depending on type, the invalidation purges a single cache tag, a single URL
        # path, or all cached content for the domain.
        #
        # Domains that route to a function do not support cache invalidation.
        #
        # @param [String] domain Domain name.
        # @param [InvalidationType] type Type of reference passed. Allowed values are: tag, path, all
        # @param [String] reference Reference to invalidate. Depending on type this can be: cache tag name (up to 128 characters), URL path (up to 2048 characters). Not required when type is all.
        #
        # @return [ProxyInvalidation]
        def create_invalidation(
            domain:,
            type:,
            reference: nil
        )
            if domain.nil?
                raise Appwrite::Exception.new('Missing required parameter: "domain"')
            end

            if type.nil?
                raise Appwrite::Exception.new('Missing required parameter: "type"')
            end

            api_path = '/proxy/invalidations'

            api_params = {
                domain: domain,
                type: type,
                reference: reference,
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
                response_type: Models::ProxyInvalidation
            )
        end

        # Get a list of all the proxy rules. You can use the query params to filter
        # your results.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/databases#querying-documents). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: domain, type, trigger, deploymentResourceType, deploymentResourceId, deploymentId, deploymentVcsProviderBranch, protocol
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [ProxyRuleList]
        def list_rules(
            queries: nil,
            total: nil
        )
            api_path = '/proxy/rules'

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
                response_type: Models::ProxyRuleList
            )
        end

        # Create a new proxy rule for serving Appwrite&#039;s API on custom domain.
        #
        # Rule ID is automatically generated as MD5 hash of a rule domain for
        # performance purposes.
        #
        # @param [String] domain Domain name.
        #
        # @return [ProxyRule]
        def create_api_rule(
            domain:
        )
            if domain.nil?
                raise Appwrite::Exception.new('Missing required parameter: "domain"')
            end

            api_path = '/proxy/rules/api'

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
                response_type: Models::ProxyRule
            )
        end

        # Create a new proxy rule for executing Appwrite Function on custom domain.
        #
        # Rule ID is automatically generated as MD5 hash of a rule domain for
        # performance purposes.
        #
        # @param [String] domain Domain name.
        # @param [String] function_id ID of function to be executed.
        # @param [String] branch Name of VCS branch to deploy changes automatically
        #
        # @return [ProxyRule]
        def create_function_rule(
            domain:,
            function_id:,
            branch: nil
        )
            if domain.nil?
                raise Appwrite::Exception.new('Missing required parameter: "domain"')
            end

            if function_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            api_path = '/proxy/rules/function'

            api_params = {
                domain: domain,
                functionId: function_id,
                branch: branch,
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
                response_type: Models::ProxyRule
            )
        end

        # Create a new proxy rule for to redirect from custom domain to another
        # domain.
        #
        # Rule ID is automatically generated as MD5 hash of a rule domain for
        # performance purposes.
        #
        # @param [String] domain Domain name.
        # @param [String] url Target URL of redirection
        # @param [StatusCode] status_code Status code of redirection
        # @param [String] resource_id ID of parent resource.
        # @param [ProxyResourceType] resource_type Type of parent resource.
        #
        # @return [ProxyRule]
        def create_redirect_rule(
            domain:,
            url:,
            status_code:,
            resource_id:,
            resource_type:
        )
            if domain.nil?
                raise Appwrite::Exception.new('Missing required parameter: "domain"')
            end

            if url.nil?
                raise Appwrite::Exception.new('Missing required parameter: "url"')
            end

            if status_code.nil?
                raise Appwrite::Exception.new('Missing required parameter: "statusCode"')
            end

            if resource_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "resourceId"')
            end

            if resource_type.nil?
                raise Appwrite::Exception.new('Missing required parameter: "resourceType"')
            end

            api_path = '/proxy/rules/redirect'

            api_params = {
                domain: domain,
                url: url,
                statusCode: status_code,
                resourceId: resource_id,
                resourceType: resource_type,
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
                response_type: Models::ProxyRule
            )
        end

        # Create a new proxy rule for serving Appwrite Site on custom domain.
        #
        # Rule ID is automatically generated as MD5 hash of a rule domain for
        # performance purposes.
        #
        # @param [String] domain Domain name.
        # @param [String] site_id ID of site to be executed.
        # @param [String] branch Name of VCS branch to deploy changes automatically
        #
        # @return [ProxyRule]
        def create_site_rule(
            domain:,
            site_id:,
            branch: nil
        )
            if domain.nil?
                raise Appwrite::Exception.new('Missing required parameter: "domain"')
            end

            if site_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            api_path = '/proxy/rules/site'

            api_params = {
                domain: domain,
                siteId: site_id,
                branch: branch,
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
                response_type: Models::ProxyRule
            )
        end

        # Create an SMTP ingress rule that asynchronously executes an Appwrite
        # Function for incoming email.
        #
        # @param [String] domain Domain that receives email.
        # @param [String] function_id ID of function to execute.
        # @param [String] branch Name of VCS branch to deploy changes automatically.
        #
        # @return [ProxyRule]
        def create_smtp_rule(
            domain:,
            function_id:,
            branch: nil
        )
            if domain.nil?
                raise Appwrite::Exception.new('Missing required parameter: "domain"')
            end

            if function_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            api_path = '/proxy/rules/smtp'

            api_params = {
                domain: domain,
                functionId: function_id,
                branch: branch,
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
                response_type: Models::ProxyRule
            )
        end

        # Get a proxy rule by its unique ID.
        #
        # @param [String] rule_id Rule ID.
        #
        # @return [ProxyRule]
        def get_rule(
            rule_id:
        )
            if rule_id.nil? || rule_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "ruleId"')
            end

            api_path = '/proxy/rules/{ruleId}'
                .gsub('{ruleId}', @client.encode_path(rule_id))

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
                response_type: Models::ProxyRule
            )
        end

        # Delete a proxy rule by its unique ID.
        #
        # @param [String] rule_id Rule ID.
        #
        # @return []
        def delete_rule(
            rule_id:
        )
            if rule_id.nil? || rule_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "ruleId"')
            end

            api_path = '/proxy/rules/{ruleId}'
                .gsub('{ruleId}', @client.encode_path(rule_id))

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

        # Update the function and VCS branch a function proxy rule executes. The rule
        # domain cannot be changed.
        #
        # @param [String] rule_id Rule ID.
        # @param [String] function_id ID of function to be executed.
        # @param [String] branch Name of VCS branch to deploy changes automatically
        #
        # @return [ProxyRule]
        def update_function_rule(
            rule_id:,
            function_id:,
            branch: nil
        )
            if rule_id.nil? || rule_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "ruleId"')
            end

            if function_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            api_path = '/proxy/rules/{ruleId}/function'
                .gsub('{ruleId}', @client.encode_path(rule_id))

            api_params = {
                functionId: function_id,
                branch: branch,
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
                response_type: Models::ProxyRule
            )
        end

        # Update the target URL, status code and parent resource of a redirect proxy
        # rule. The rule domain cannot be changed.
        #
        # @param [String] rule_id Rule ID.
        # @param [String] url Target URL of redirection
        # @param [StatusCode] status_code Status code of redirection
        # @param [String] resource_id ID of parent resource.
        # @param [ProxyResourceType] resource_type Type of parent resource.
        #
        # @return [ProxyRule]
        def update_redirect_rule(
            rule_id:,
            url:,
            status_code:,
            resource_id:,
            resource_type:
        )
            if rule_id.nil? || rule_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "ruleId"')
            end

            if url.nil?
                raise Appwrite::Exception.new('Missing required parameter: "url"')
            end

            if status_code.nil?
                raise Appwrite::Exception.new('Missing required parameter: "statusCode"')
            end

            if resource_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "resourceId"')
            end

            if resource_type.nil?
                raise Appwrite::Exception.new('Missing required parameter: "resourceType"')
            end

            api_path = '/proxy/rules/{ruleId}/redirect'
                .gsub('{ruleId}', @client.encode_path(rule_id))

            api_params = {
                url: url,
                statusCode: status_code,
                resourceId: resource_id,
                resourceType: resource_type,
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
                response_type: Models::ProxyRule
            )
        end

        # Update the site and VCS branch a site proxy rule serves. The rule domain
        # cannot be changed.
        #
        # @param [String] rule_id Rule ID.
        # @param [String] site_id ID of site to be executed.
        # @param [String] branch Name of VCS branch to deploy changes automatically
        #
        # @return [ProxyRule]
        def update_site_rule(
            rule_id:,
            site_id:,
            branch: nil
        )
            if rule_id.nil? || rule_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "ruleId"')
            end

            if site_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            api_path = '/proxy/rules/{ruleId}/site'
                .gsub('{ruleId}', @client.encode_path(rule_id))

            api_params = {
                siteId: site_id,
                branch: branch,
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
                response_type: Models::ProxyRule
            )
        end

        # If not succeeded yet, retry verification process of a proxy rule domain.
        # This endpoint triggers domain verification by checking DNS records. If
        # verification is successful, a TLS certificate will be automatically
        # provisioned for the domain asynchronously in the background. A verified
        # rule whose certificate renewal failed or is blocked, or whose certificate
        # expired, is checked the same way, and its certificate renewed in the
        # background.
        #
        # A domain may also be assigned to a project with a TXT record at
        # `_appwrite.&lt;domain&gt;` holding the project ID. The record is optional until
        # another project tries to add the domain: from then on, an unverified rule
        # verifies only once the record holds this project&#039;s ID, as listed in the
        # rule&#039;s records. A domain assigned to another project never verifies here,
        # and publishing the record lets this project claim a domain another one
        # holds.
        #
        # @param [String] rule_id Rule ID.
        #
        # @return [ProxyRule]
        def update_rule_status(
            rule_id:
        )
            if rule_id.nil? || rule_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "ruleId"')
            end

            api_path = '/proxy/rules/{ruleId}/status'
                .gsub('{ruleId}', @client.encode_path(rule_id))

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
                response_type: Models::ProxyRule
            )
        end
    end
end
