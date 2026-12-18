# frozen_string_literal: true

module Appwrite
    class Sites < Service
        def initialize(client)
            @client = client
        end

        # Get a list of all the project&#039;s sites. You can use the query params to
        # filter your results.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: name, enabled, framework, deploymentId, buildCommand, installCommand, outputDirectory, installationId
        # @param [String] search Search term to filter your list results. Max length: 256 chars.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [SiteList]
        def list(
            queries: nil,
            search: nil,
            total: nil
        )
            api_path = '/sites'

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
                response_type: Models::SiteList
            )
        end

        # Create a new site.
        #
        # @param [String] site_id Site ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] name Site name. Max length: 128 chars.
        # @param [Framework] framework Sites framework.
        # @param [BuildRuntime] build_runtime Runtime to use during build step.
        # @param [] enabled Is site enabled? When set to &#039;disabled&#039;, users cannot access the site but Server SDKs with and API key can still access the site. No data is lost when this is toggled.
        # @param [] logging When disabled, request logs will exclude logs and errors, and site responses will be slightly faster.
        # @param [Integer] timeout Maximum request time in seconds.
        # @param [String] install_command Install Command.
        # @param [String] build_command Build Command.
        # @param [String] start_command Custom start command. Leave empty to use default.
        # @param [String] output_directory Output Directory for site.
        # @param [Adapter] adapter Framework adapter defining rendering strategy. Allowed values are: static, ssr
        # @param [String] installation_id Appwrite Installation ID for VCS (Version Control System) deployment.
        # @param [String] fallback_file Fallback file for single page application sites.
        # @param [String] provider_repository_id Repository ID of the repo linked to the site.
        # @param [String] provider_branch Production branch for the repo linked to the site.
        # @param [] provider_silent_mode Is the VCS (Version Control System) connection in silent mode for the repo linked to the site? In silent mode, no comments or checks are posted to commits and pull requests.
        # @param [String] provider_root_directory Path to site code in the linked repo.
        # @param [Array] provider_branches List of branch name patterns to trigger automatic deployments. Supports wildcards. Leave empty to deploy on all branches.
        # @param [Array] provider_paths List of file path patterns to trigger automatic deployments. Supports wildcards. Leave empty to deploy on all file changes.
        # @param [String] build_specification Build specification for the site deployments.
        # @param [String] runtime_specification Runtime specification for the SSR executions.
        # @param [Integer] deployment_retention Days to keep non-active deployments before deletion. Value 0 keeps all deployments unless the server applies a default retention.
        # @param [Array] scopes List of scopes allowed for API key auto-generated for every site build and SSR execution. Maximum of 200 scopes are allowed.
        # @param [String] description Optional description for the site.
        # @param [] provider_comments Post a build summary on pull requests for the repo linked to the site. Commit statuses are still reported when disabled. Ignored in silent mode.
        # @param [] provider_deployments Deploy every push that matches the branch and path rules for the repo linked to the site. When disabled, deploy manually.
        # @param [] provider_statuses Report the build status on each commit for the repo linked to the site. Ignored in silent mode.
        #
        # @return [Site]
        def create(
            site_id:,
            name:,
            framework:,
            build_runtime:,
            enabled: nil,
            logging: nil,
            timeout: nil,
            install_command: nil,
            build_command: nil,
            start_command: nil,
            output_directory: nil,
            adapter: nil,
            installation_id: nil,
            fallback_file: nil,
            provider_repository_id: nil,
            provider_branch: nil,
            provider_silent_mode: nil,
            provider_root_directory: nil,
            provider_branches: nil,
            provider_paths: nil,
            build_specification: nil,
            runtime_specification: nil,
            deployment_retention: nil,
            scopes: nil,
            description: nil,
            provider_comments: nil,
            provider_deployments: nil,
            provider_statuses: nil
        )
            if site_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if framework.nil?
                raise Appwrite::Exception.new('Missing required parameter: "framework"')
            end

            if build_runtime.nil?
                raise Appwrite::Exception.new('Missing required parameter: "buildRuntime"')
            end

            api_path = '/sites'

            api_params = {
                siteId: site_id,
                name: name,
                framework: framework,
                enabled: enabled,
                logging: logging,
                timeout: timeout,
                installCommand: install_command,
                buildCommand: build_command,
                startCommand: start_command,
                outputDirectory: output_directory,
                buildRuntime: build_runtime,
                adapter: adapter,
                installationId: installation_id,
                fallbackFile: fallback_file,
                providerRepositoryId: provider_repository_id,
                providerBranch: provider_branch,
                providerSilentMode: provider_silent_mode,
                providerRootDirectory: provider_root_directory,
                providerBranches: provider_branches,
                providerPaths: provider_paths,
                buildSpecification: build_specification,
                runtimeSpecification: runtime_specification,
                deploymentRetention: deployment_retention,
                scopes: scopes,
                description: description,
                providerComments: provider_comments,
                providerDeployments: provider_deployments,
                providerStatuses: provider_statuses,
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
                response_type: Models::Site
            )
        end

        # Get a list of all frameworks that are currently available on the server
        # instance.
        #
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: key, name, buildRuntime, runtimes
        #
        # @return [FrameworkList]
        def list_frameworks(
            total: nil,
            queries: nil
        )
            api_path = '/sites/frameworks'

            api_params = {
                total: total,
                queries: queries,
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
                response_type: Models::FrameworkList
            )
        end

        # List allowed site specifications for this instance.
        #
        # @param [String] type Specification type to list. Can be one of: runtimes, builds. Defaults to runtimes.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [SpecificationList]
        def list_specifications(
            type: nil,
            total: nil
        )
            api_path = '/sites/specifications'

            api_params = {
                type: type,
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
                response_type: Models::SpecificationList
            )
        end

        # Get a site by its unique ID.
        #
        # @param [String] site_id Site ID.
        #
        # @return [Site]
        def get(
            site_id:
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            api_path = '/sites/{siteId}'
                .gsub('{siteId}', @client.encode_path(site_id))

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
                response_type: Models::Site
            )
        end

        # Update site by its unique ID.
        #
        # @param [String] site_id Site ID.
        # @param [String] name Site name. Max length: 128 chars.
        # @param [Framework] framework Sites framework.
        # @param [] enabled Is site enabled? When set to &#039;disabled&#039;, users cannot access the site but Server SDKs with and API key can still access the site. No data is lost when this is toggled.
        # @param [] logging When disabled, request logs will exclude logs and errors, and site responses will be slightly faster.
        # @param [Integer] timeout Maximum request time in seconds.
        # @param [String] install_command Install Command.
        # @param [String] build_command Build Command.
        # @param [String] start_command Custom start command. Leave empty to use default.
        # @param [String] output_directory Output Directory for site.
        # @param [BuildRuntime] build_runtime Runtime to use during build step.
        # @param [Adapter] adapter Framework adapter defining rendering strategy. Allowed values are: static, ssr
        # @param [String] fallback_file Fallback file for single page application sites.
        # @param [String] installation_id Appwrite Installation ID for VCS (Version Control System) deployment.
        # @param [String] provider_repository_id Repository ID of the repo linked to the site.
        # @param [String] provider_branch Production branch for the repo linked to the site.
        # @param [] provider_silent_mode Is the VCS (Version Control System) connection in silent mode for the repo linked to the site? In silent mode, no comments or checks are posted to commits and pull requests.
        # @param [String] provider_root_directory Path to site code in the linked repo.
        # @param [Array] provider_branches List of branch name patterns to trigger automatic deployments. Supports wildcards. Leave empty to deploy on all branches.
        # @param [Array] provider_paths List of file path patterns to trigger automatic deployments. Supports wildcards. Leave empty to deploy on all file changes.
        # @param [String] build_specification Build specification for the site deployments.
        # @param [String] runtime_specification Runtime specification for the SSR executions.
        # @param [Integer] deployment_retention Days to keep non-active deployments before deletion. Value 0 keeps all deployments unless the server applies a default retention.
        # @param [Array] scopes List of scopes allowed for API key auto-generated for every site build and SSR execution. Maximum of 200 scopes are allowed.
        # @param [String] description Optional description for the site.
        # @param [] provider_comments Post a build summary on pull requests for the repo linked to the site. Commit statuses are still reported when disabled. Ignored in silent mode.
        # @param [] provider_deployments Deploy every push that matches the branch and path rules for the repo linked to the site. When disabled, deploy manually.
        # @param [] provider_statuses Report the build status on each commit for the repo linked to the site. Ignored in silent mode.
        #
        # @return [Site]
        def update(
            site_id:,
            name:,
            framework:,
            enabled: nil,
            logging: nil,
            timeout: nil,
            install_command: nil,
            build_command: nil,
            start_command: nil,
            output_directory: nil,
            build_runtime: nil,
            adapter: nil,
            fallback_file: nil,
            installation_id: nil,
            provider_repository_id: nil,
            provider_branch: nil,
            provider_silent_mode: nil,
            provider_root_directory: nil,
            provider_branches: nil,
            provider_paths: nil,
            build_specification: nil,
            runtime_specification: nil,
            deployment_retention: nil,
            scopes: nil,
            description: nil,
            provider_comments: nil,
            provider_deployments: nil,
            provider_statuses: nil
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if framework.nil?
                raise Appwrite::Exception.new('Missing required parameter: "framework"')
            end

            api_path = '/sites/{siteId}'
                .gsub('{siteId}', @client.encode_path(site_id))

            api_params = {
                name: name,
                framework: framework,
                enabled: enabled,
                logging: logging,
                timeout: timeout,
                installCommand: install_command,
                buildCommand: build_command,
                startCommand: start_command,
                outputDirectory: output_directory,
                buildRuntime: build_runtime,
                adapter: adapter,
                fallbackFile: fallback_file,
                installationId: installation_id,
                providerRepositoryId: provider_repository_id,
                providerBranch: provider_branch,
                providerSilentMode: provider_silent_mode,
                providerRootDirectory: provider_root_directory,
                providerBranches: provider_branches,
                providerPaths: provider_paths,
                buildSpecification: build_specification,
                runtimeSpecification: runtime_specification,
                deploymentRetention: deployment_retention,
                scopes: scopes,
                description: description,
                providerComments: provider_comments,
                providerDeployments: provider_deployments,
                providerStatuses: provider_statuses,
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
                response_type: Models::Site
            )
        end

        # Delete a site by its unique ID.
        #
        # @param [String] site_id Site ID.
        #
        # @return []
        def delete(
            site_id:
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            api_path = '/sites/{siteId}'
                .gsub('{siteId}', @client.encode_path(site_id))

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

        # Turn analytics on or off for a site. Turning it on links an analytics
        # property named after the site, creating one on first use, and injects the
        # tracker into pages served on the site&#039;s production domains. Turning it on
        # also needs the `analytics.write` scope. Turning it off stops the injection
        # and keeps the property and its data.
        #
        # @param [String] site_id Site ID.
        # @param [] enabled Inject the analytics tracker into the site&#039;s production domains. Injected pageviews and events are billed as analytics usage.
        #
        # @return [Site]
        def update_analytics(
            site_id:,
            enabled:
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if enabled.nil?
                raise Appwrite::Exception.new('Missing required parameter: "enabled"')
            end

            api_path = '/sites/{siteId}/analytics'
                .gsub('{siteId}', @client.encode_path(site_id))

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
                response_type: Models::Site
            )
        end

        # Update the site active deployment. Use this endpoint to switch the code
        # deployment that should be used when visitor opens your site.
        #
        # @param [String] site_id Site ID.
        # @param [String] deployment_id Deployment ID.
        #
        # @return [Site]
        def update_site_deployment(
            site_id:,
            deployment_id:
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if deployment_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "deploymentId"')
            end

            api_path = '/sites/{siteId}/deployment'
                .gsub('{siteId}', @client.encode_path(site_id))

            api_params = {
                deploymentId: deployment_id,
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
                response_type: Models::Site
            )
        end

        # Get a list of all the site&#039;s code deployments. You can use the query params
        # to filter your results.
        #
        # @param [String] site_id Site ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: buildSize, sourceSize, totalSize, buildDuration, status, activate, type
        # @param [String] search Search term to filter your list results. Max length: 256 chars.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [DeploymentList]
        def list_deployments(
            site_id:,
            queries: nil,
            search: nil,
            total: nil
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            api_path = '/sites/{siteId}/deployments'
                .gsub('{siteId}', @client.encode_path(site_id))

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
                response_type: Models::DeploymentList
            )
        end

        # Create a new site code deployment. Use this endpoint to upload a new
        # version of your site code. To activate your newly uploaded code, you&#039;ll
        # need to update the site&#039;s deployment to use your new deployment ID.
        #
        # @param [String] site_id Site ID.
        # @param [file] code Tar or gzip-compressed tar file with your code package. When used with the Appwrite CLI, pass the path to your code directory, and the CLI will automatically package your code. Use a path that is within the current directory.
        # @param [String] install_command Install Commands.
        # @param [String] build_command Build Commands.
        # @param [String] output_directory Output Directory.
        # @param [] activate Automatically activate the deployment when it is finished building.
        #
        # @return [Deployment]
        def create_deployment(
            site_id:,
            code:,
            install_command: nil,
            build_command: nil,
            output_directory: nil,
            activate: nil,
            on_progress: nil
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if code.nil?
                raise Appwrite::Exception.new('Missing required parameter: "code"')
            end

            api_path = '/sites/{siteId}/deployments'
                .gsub('{siteId}', @client.encode_path(site_id))

            api_params = {
                installCommand: install_command,
                buildCommand: build_command,
                outputDirectory: output_directory,
                code: code,
                activate: activate,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'multipart/form-data',
                "accept": 'application/json',
            }

            id_param_name = nil
            param_name = 'code'

            @client.chunked_upload(
                path: api_path,
                headers: api_headers,
                params: api_params,
                param_name: param_name,
                id_param_name: id_param_name,
                on_progress: on_progress,
                method: 'POST',
                response_type: Models::Deployment
            )
        end

        # Create a new build for an existing site deployment. This endpoint allows
        # you to rebuild a deployment with the updated site configuration, including
        # its commands and output directory if they have been modified. The build
        # process will be queued and executed asynchronously. The original
        # deployment&#039;s code will be preserved and used for the new build.
        #
        # @param [String] site_id Site ID.
        # @param [String] deployment_id Deployment ID.
        #
        # @return [Deployment]
        def create_duplicate_deployment(
            site_id:,
            deployment_id:
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if deployment_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "deploymentId"')
            end

            api_path = '/sites/{siteId}/deployments/duplicate'
                .gsub('{siteId}', @client.encode_path(site_id))

            api_params = {
                deploymentId: deployment_id,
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
                response_type: Models::Deployment
            )
        end

        # Create a deployment based on a template.
        #
        # Use this endpoint with combination of
        # [listTemplates](https://appwrite.io/docs/products/sites/templates) to find
        # the template details.
        #
        # @param [String] site_id Site ID.
        # @param [String] repository Repository name of the template.
        # @param [String] owner The name of the owner of the template.
        # @param [String] root_directory Path to site code in the template repo.
        # @param [TemplateReferenceType] type Type for the reference provided. Can be commit, branch, or tag
        # @param [String] reference Reference value, can be a commit hash, branch name, or release tag
        # @param [] activate Automatically activate the deployment when it is finished building.
        #
        # @return [Deployment]
        def create_template_deployment(
            site_id:,
            repository:,
            owner:,
            root_directory:,
            type:,
            reference:,
            activate: nil
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if repository.nil?
                raise Appwrite::Exception.new('Missing required parameter: "repository"')
            end

            if owner.nil?
                raise Appwrite::Exception.new('Missing required parameter: "owner"')
            end

            if root_directory.nil?
                raise Appwrite::Exception.new('Missing required parameter: "rootDirectory"')
            end

            if type.nil?
                raise Appwrite::Exception.new('Missing required parameter: "type"')
            end

            if reference.nil?
                raise Appwrite::Exception.new('Missing required parameter: "reference"')
            end

            api_path = '/sites/{siteId}/deployments/template'
                .gsub('{siteId}', @client.encode_path(site_id))

            api_params = {
                repository: repository,
                owner: owner,
                rootDirectory: root_directory,
                type: type,
                reference: reference,
                activate: activate,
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
                response_type: Models::Deployment
            )
        end

        # Create a deployment when a site is connected to VCS.
        #
        # This endpoint lets you create deployment from a branch, commit, or a tag.
        #
        # @param [String] site_id Site ID.
        # @param [VCSReferenceType] type Type of reference passed. Allowed values are: branch, commit
        # @param [String] reference VCS reference to create deployment from. Depending on type this can be: branch name, commit hash
        # @param [] activate Automatically activate the deployment when it is finished building.
        #
        # @return [Deployment]
        def create_vcs_deployment(
            site_id:,
            type:,
            reference:,
            activate: nil
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if type.nil?
                raise Appwrite::Exception.new('Missing required parameter: "type"')
            end

            if reference.nil?
                raise Appwrite::Exception.new('Missing required parameter: "reference"')
            end

            api_path = '/sites/{siteId}/deployments/vcs'
                .gsub('{siteId}', @client.encode_path(site_id))

            api_params = {
                type: type,
                reference: reference,
                activate: activate,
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
                response_type: Models::Deployment
            )
        end

        # Get a site deployment by its unique ID.
        #
        # @param [String] site_id Site ID.
        # @param [String] deployment_id Deployment ID.
        #
        # @return [Deployment]
        def get_deployment(
            site_id:,
            deployment_id:
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if deployment_id.nil? || deployment_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "deploymentId"')
            end

            api_path = '/sites/{siteId}/deployments/{deploymentId}'
                .gsub('{siteId}', @client.encode_path(site_id))
                .gsub('{deploymentId}', @client.encode_path(deployment_id))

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
                response_type: Models::Deployment
            )
        end

        # Delete a site deployment by its unique ID.
        #
        # @param [String] site_id Site ID.
        # @param [String] deployment_id Deployment ID.
        #
        # @return []
        def delete_deployment(
            site_id:,
            deployment_id:
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if deployment_id.nil? || deployment_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "deploymentId"')
            end

            api_path = '/sites/{siteId}/deployments/{deploymentId}'
                .gsub('{siteId}', @client.encode_path(site_id))
                .gsub('{deploymentId}', @client.encode_path(deployment_id))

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

        # Get a site deployment content by its unique ID. The endpoint response
        # return with a &#039;Content-Disposition: attachment&#039; header that tells the
        # browser to start downloading the file to user downloads directory.
        #
        # @param [String] site_id Site ID.
        # @param [String] deployment_id Deployment ID.
        # @param [DeploymentDownloadType] type Deployment file to download. Can be: &quot;source&quot;, &quot;output&quot;.
        # @param [String] token Presigned source-download token for accessing this deployment without a session (jobs-service).
        #
        # @return []
        def get_deployment_download(
            site_id:,
            deployment_id:,
            type: nil,
            token: nil
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if deployment_id.nil? || deployment_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "deploymentId"')
            end

            api_path = '/sites/{siteId}/deployments/{deploymentId}/download'
                .gsub('{siteId}', @client.encode_path(site_id))
                .gsub('{deploymentId}', @client.encode_path(deployment_id))

            api_params = {
                type: type,
                token: token,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": '*/*',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # Cancel an ongoing site deployment build. If the build is already in
        # progress, it will be stopped and marked as canceled. If the build hasn&#039;t
        # started yet, it will be marked as canceled without executing. You cannot
        # cancel builds that have already completed (status &#039;ready&#039;) or failed. The
        # response includes the final build status and details.
        #
        # @param [String] site_id Site ID.
        # @param [String] deployment_id Deployment ID.
        #
        # @return [Deployment]
        def update_deployment_status(
            site_id:,
            deployment_id:
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if deployment_id.nil? || deployment_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "deploymentId"')
            end

            api_path = '/sites/{siteId}/deployments/{deploymentId}/status'
                .gsub('{siteId}', @client.encode_path(site_id))
                .gsub('{deploymentId}', @client.encode_path(deployment_id))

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
                response_type: Models::Deployment
            )
        end

        # Get a list of all site logs. You can use the query params to filter your
        # results.
        #
        # @param [String] site_id Site ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: trigger, status, responseStatusCode, duration, requestMethod, requestPath, deploymentId
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [ExecutionList]
        def list_logs(
            site_id:,
            queries: nil,
            total: nil
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            api_path = '/sites/{siteId}/logs'
                .gsub('{siteId}', @client.encode_path(site_id))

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
                response_type: Models::ExecutionList
            )
        end

        # Get a site request log by its unique ID.
        #
        # @param [String] site_id Site ID.
        # @param [String] log_id Log ID.
        #
        # @return [Execution]
        def get_log(
            site_id:,
            log_id:
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if log_id.nil? || log_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "logId"')
            end

            api_path = '/sites/{siteId}/logs/{logId}'
                .gsub('{siteId}', @client.encode_path(site_id))
                .gsub('{logId}', @client.encode_path(log_id))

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
                response_type: Models::Execution
            )
        end

        # Delete a site log by its unique ID.
        #
        # @param [String] site_id Site ID.
        # @param [String] log_id Log ID.
        #
        # @return []
        def delete_log(
            site_id:,
            log_id:
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if log_id.nil? || log_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "logId"')
            end

            api_path = '/sites/{siteId}/logs/{logId}'
                .gsub('{siteId}', @client.encode_path(site_id))
                .gsub('{logId}', @client.encode_path(log_id))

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

        # Get a list of all variables of a specific site.
        #
        # @param [String] site_id Site unique ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: key, resourceType, resourceId, secret
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [VariableList]
        def list_variables(
            site_id:,
            queries: nil,
            total: nil
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            api_path = '/sites/{siteId}/variables'
                .gsub('{siteId}', @client.encode_path(site_id))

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

        # Create a new site variable. These variables can be accessed during build
        # and runtime (server-side rendering) as environment variables.
        #
        # @param [String] site_id Site unique ID.
        # @param [String] variable_id Variable ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] key Variable key. Letters, digits and underscores only, must not start with a digit. Max length: 255 chars.
        # @param [String] value Variable value. Max length: 8192 chars.
        # @param [] secret Secret variables can be updated or deleted, but only sites can read them during build and runtime.
        # @param [String] description Optional description for the variable.
        #
        # @return [Variable]
        def create_variable(
            site_id:,
            variable_id:,
            key:,
            value:,
            secret: nil,
            description: nil
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if variable_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "variableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if value.nil?
                raise Appwrite::Exception.new('Missing required parameter: "value"')
            end

            api_path = '/sites/{siteId}/variables'
                .gsub('{siteId}', @client.encode_path(site_id))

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
        # @param [String] site_id Site unique ID.
        # @param [String] variable_id Variable unique ID.
        #
        # @return [Variable]
        def get_variable(
            site_id:,
            variable_id:
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if variable_id.nil? || variable_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "variableId"')
            end

            api_path = '/sites/{siteId}/variables/{variableId}'
                .gsub('{siteId}', @client.encode_path(site_id))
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
        # @param [String] site_id Site unique ID.
        # @param [String] variable_id Variable unique ID.
        # @param [String] key Variable key. Letters, digits and underscores only, must not start with a digit. Max length: 255 chars.
        # @param [String] value Variable value. Max length: 8192 chars.
        # @param [] secret Secret variables can be updated or deleted, but only sites can read them during build and runtime.
        # @param [String] description Optional description for the variable.
        #
        # @return [Variable]
        def update_variable(
            site_id:,
            variable_id:,
            key: nil,
            value: nil,
            secret: nil,
            description: nil
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if variable_id.nil? || variable_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "variableId"')
            end

            api_path = '/sites/{siteId}/variables/{variableId}'
                .gsub('{siteId}', @client.encode_path(site_id))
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
        # @param [String] site_id Site unique ID.
        # @param [String] variable_id Variable unique ID.
        #
        # @return []
        def delete_variable(
            site_id:,
            variable_id:
        )
            if site_id.nil? || site_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "siteId"')
            end

            if variable_id.nil? || variable_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "variableId"')
            end

            api_path = '/sites/{siteId}/variables/{variableId}'
                .gsub('{siteId}', @client.encode_path(site_id))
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
    end
end
