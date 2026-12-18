# frozen_string_literal: true

module Appwrite
    class Functions < Service
        def initialize(client)
            @client = client
        end

        # Get a list of all the project&#039;s functions. You can use the query params to
        # filter your results.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: name, enabled, runtime, deploymentId, schedule, scheduleNext, schedulePrevious, timeout, entrypoint, commands, installationId
        # @param [String] search Search term to filter your list results. Max length: 256 chars.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [FunctionList]
        def list(
            queries: nil,
            search: nil,
            total: nil
        )
            api_path = '/functions'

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
                response_type: Models::FunctionList
            )
        end

        # Create a new function. You can pass a list of
        # [permissions](https://appwrite.io/docs/permissions) to allow different
        # project users or team with access to execute the function using the client
        # API.
        #
        # @param [String] function_id Function ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] name Function name. Max length: 128 chars.
        # @param [Runtime] runtime Execution runtime.
        # @param [Array] execute An array of role strings with execution permissions. By default no user is granted with any execute permissions. [learn more about roles](https://appwrite.io/docs/permissions#permission-roles). Maximum of 100 roles are allowed, each 64 characters long.
        # @param [Array] events Events list. Maximum of 100 events are allowed.
        # @param [String] schedule Schedule CRON syntax. Cannot be combined with interval.
        # @param [Integer] timeout Function maximum execution time in seconds.
        # @param [] enabled Is function enabled? When set to &#039;disabled&#039;, users cannot access the function but Server SDKs with and API key can still access the function. No data is lost when this is toggled.
        # @param [] logging When disabled, executions will exclude logs and errors, and will be slightly faster. Disabled by default.
        # @param [String] entrypoint Entrypoint File. This path is relative to the &quot;providerRootDirectory&quot;.
        # @param [String] commands Build Commands.
        # @param [Array] scopes List of scopes allowed for API key auto-generated for every execution. Maximum of 200 scopes are allowed.
        # @param [String] installation_id Appwrite Installation ID for VCS (Version Control System) deployment.
        # @param [String] provider_repository_id Repository ID of the repo linked to the function.
        # @param [String] provider_branch Production branch for the repo linked to the function.
        # @param [] provider_silent_mode Is the VCS (Version Control System) connection in silent mode for the repo linked to the function? In silent mode, no comments or checks are posted to commits and pull requests.
        # @param [String] provider_root_directory Path to function code in the linked repo.
        # @param [Array] provider_branches List of branch name patterns to trigger automatic deployments. Supports wildcards. Leave empty to deploy on all branches.
        # @param [Array] provider_paths List of file path patterns to trigger automatic deployments. Supports wildcards. Leave empty to deploy on all file changes.
        # @param [String] build_specification Build specification for the function deployments.
        # @param [String] runtime_specification Runtime specification for the function executions.
        # @param [Integer] deployment_retention Days to keep non-active deployments before deletion. Value 0 keeps all deployments unless the server applies a default retention.
        # @param [Integer] interval Minutes between scheduled executions. Appwrite picks when within each interval the function runs. Use 0 to disable. Cannot be combined with schedule.
        # @param [String] description Optional description for the function.
        # @param [] provider_comments Post a build summary on pull requests for the repo linked to the function. Commit statuses are still reported when disabled. Ignored in silent mode.
        # @param [] provider_deployments Deploy every push that matches the branch and path rules for the repo linked to the function. When disabled, deploy manually.
        # @param [] provider_statuses Report the build status on each commit for the repo linked to the function. Ignored in silent mode.
        # @param [String] framework Web framework the function runs, such as `express`. The function&#039;s code is then an app of that framework, listening on the `PORT` environment variable. Leave empty for a function written for the Appwrite runtime.
        #
        # @return [Function]
        def create(
            function_id:,
            name:,
            runtime:,
            execute: nil,
            events: nil,
            schedule: nil,
            timeout: nil,
            enabled: nil,
            logging: nil,
            entrypoint: nil,
            commands: nil,
            scopes: nil,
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
            interval: nil,
            description: nil,
            provider_comments: nil,
            provider_deployments: nil,
            provider_statuses: nil,
            framework: nil
        )
            if function_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            if runtime.nil?
                raise Appwrite::Exception.new('Missing required parameter: "runtime"')
            end

            api_path = '/functions'

            api_params = {
                functionId: function_id,
                name: name,
                runtime: runtime,
                execute: execute,
                events: events,
                schedule: schedule,
                timeout: timeout,
                enabled: enabled,
                logging: logging,
                entrypoint: entrypoint,
                commands: commands,
                scopes: scopes,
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
                interval: interval,
                description: description,
                providerComments: provider_comments,
                providerDeployments: provider_deployments,
                providerStatuses: provider_statuses,
                framework: framework,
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
                response_type: Models::Function
            )
        end

        # List the web frameworks functions can run on this server, such as Express,
        # with the runtimes each one supports.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: key, name, runtimes
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [FunctionFrameworkList]
        def list_frameworks(
            queries: nil,
            total: nil
        )
            api_path = '/functions/frameworks'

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
                response_type: Models::FunctionFrameworkList
            )
        end

        # Get a list of all runtimes that are currently active on your instance.
        #
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: key, name, version, base, image, logo, supports
        #
        # @return [RuntimeList]
        def list_runtimes(
            total: nil,
            queries: nil
        )
            api_path = '/functions/runtimes'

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
                response_type: Models::RuntimeList
            )
        end

        # List allowed function specifications for this instance.
        #
        # @param [String] type Specification type to list. Can be one of: runtimes, builds. Defaults to runtimes.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [SpecificationList]
        def list_specifications(
            type: nil,
            total: nil
        )
            api_path = '/functions/specifications'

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

        # Get a function by its unique ID.
        #
        # @param [String] function_id Function ID.
        #
        # @return [Function]
        def get(
            function_id:
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            api_path = '/functions/{functionId}'
                .gsub('{functionId}', @client.encode_path(function_id))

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
                response_type: Models::Function
            )
        end

        # Update function by its unique ID.
        #
        # @param [String] function_id Function ID.
        # @param [String] name Function name. Max length: 128 chars.
        # @param [Runtime] runtime Execution runtime.
        # @param [Array] execute An array of role strings with execution permissions. By default no user is granted with any execute permissions. [learn more about roles](https://appwrite.io/docs/permissions#permission-roles). Maximum of 100 roles are allowed, each 64 characters long.
        # @param [Array] events Events list. Maximum of 100 events are allowed.
        # @param [String] schedule Schedule CRON syntax. Cannot be combined with interval.
        # @param [Integer] timeout Maximum execution time in seconds.
        # @param [] enabled Is function enabled? When set to &#039;disabled&#039;, users cannot access the function but Server SDKs with and API key can still access the function. No data is lost when this is toggled.
        # @param [] logging When disabled, executions will exclude logs and errors, and will be slightly faster.
        # @param [String] entrypoint Entrypoint File. This path is relative to the &quot;providerRootDirectory&quot;.
        # @param [String] commands Build Commands.
        # @param [Array] scopes List of scopes allowed for API Key auto-generated for every execution. Maximum of 200 scopes are allowed.
        # @param [String] installation_id Appwrite Installation ID for VCS (Version Controle System) deployment.
        # @param [String] provider_repository_id Repository ID of the repo linked to the function
        # @param [String] provider_branch Production branch for the repo linked to the function
        # @param [] provider_silent_mode Is the VCS (Version Control System) connection in silent mode for the repo linked to the function? In silent mode, no comments or checks are posted to commits and pull requests.
        # @param [String] provider_root_directory Path to function code in the linked repo.
        # @param [Array] provider_branches List of branch name patterns to trigger automatic deployments. Supports wildcards. Leave empty to deploy on all branches.
        # @param [Array] provider_paths List of file path patterns to trigger automatic deployments. Supports wildcards. Leave empty to deploy on all file changes.
        # @param [String] build_specification Build specification for the function deployments.
        # @param [String] runtime_specification Runtime specification for the function executions.
        # @param [Integer] deployment_retention Days to keep non-active deployments before deletion. Value 0 keeps all deployments unless the server applies a default retention.
        # @param [Integer] interval Minutes between scheduled executions. Appwrite picks when within each interval the function runs. Use 0 to disable. Cannot be combined with schedule. When omitted, the current interval is kept unless schedule is set.
        # @param [String] description Optional description for the function.
        # @param [] provider_comments Post a build summary on pull requests for the repo linked to the function. Commit statuses are still reported when disabled. Ignored in silent mode.
        # @param [] provider_deployments Deploy every push that matches the branch and path rules for the repo linked to the function. When disabled, deploy manually.
        # @param [] provider_statuses Report the build status on each commit for the repo linked to the function. Ignored in silent mode.
        # @param [String] framework Web framework the function runs, such as `express`. The function&#039;s code is then an app of that framework, listening on the `PORT` environment variable. Set to an empty string for a function written for the Appwrite runtime.
        # @param [] email_enabled Enable inbound email triggering for this function. When false or omitted on create, SMTP recipients are rejected. Opt-in; default is off.
        #
        # @return [Function]
        def update(
            function_id:,
            name:,
            runtime: nil,
            execute: nil,
            events: nil,
            schedule: nil,
            timeout: nil,
            enabled: nil,
            logging: nil,
            entrypoint: nil,
            commands: nil,
            scopes: nil,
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
            interval: nil,
            description: nil,
            provider_comments: nil,
            provider_deployments: nil,
            provider_statuses: nil,
            framework: nil,
            email_enabled: nil
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            api_path = '/functions/{functionId}'
                .gsub('{functionId}', @client.encode_path(function_id))

            api_params = {
                name: name,
                runtime: runtime,
                execute: execute,
                events: events,
                schedule: schedule,
                timeout: timeout,
                enabled: enabled,
                logging: logging,
                entrypoint: entrypoint,
                commands: commands,
                scopes: scopes,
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
                interval: interval,
                description: description,
                providerComments: provider_comments,
                providerDeployments: provider_deployments,
                providerStatuses: provider_statuses,
                framework: framework,
                emailEnabled: email_enabled,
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
                response_type: Models::Function
            )
        end

        # Delete a function by its unique ID.
        #
        # @param [String] function_id Function ID.
        #
        # @return []
        def delete(
            function_id:
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            api_path = '/functions/{functionId}'
                .gsub('{functionId}', @client.encode_path(function_id))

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

        # Update the function active deployment. Use this endpoint to switch the code
        # deployment that should be used when visitor opens your function.
        #
        # @param [String] function_id Function ID.
        # @param [String] deployment_id Deployment ID.
        #
        # @return [Function]
        def update_function_deployment(
            function_id:,
            deployment_id:
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            if deployment_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "deploymentId"')
            end

            api_path = '/functions/{functionId}/deployment'
                .gsub('{functionId}', @client.encode_path(function_id))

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
                response_type: Models::Function
            )
        end

        # Get a list of all the function&#039;s code deployments. You can use the query
        # params to filter your results.
        #
        # @param [String] function_id Function ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: buildSize, sourceSize, totalSize, buildDuration, status, activate, type
        # @param [String] search Search term to filter your list results. Max length: 256 chars.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [DeploymentList]
        def list_deployments(
            function_id:,
            queries: nil,
            search: nil,
            total: nil
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            api_path = '/functions/{functionId}/deployments'
                .gsub('{functionId}', @client.encode_path(function_id))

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

        # Create a new function code deployment. Use this endpoint to upload a new
        # version of your code function. To execute your newly uploaded code, you&#039;ll
        # need to update the function&#039;s deployment to use your new deployment UID.
        #
        # This endpoint accepts a tar or tar.gz file containing your code. Make sure
        # to include any dependencies your code has within the archive. You can learn
        # more about code packaging in the [Appwrite Cloud Functions
        # tutorial](https://appwrite.io/docs/functions).
        #
        # Use the &quot;command&quot; param to set the entrypoint used to execute your code.
        #
        # @param [String] function_id Function ID.
        # @param [file] code Tar or gzip-compressed tar file with your code package. When used with the Appwrite CLI, pass the path to your code directory, and the CLI will automatically package your code. Use a path that is within the current directory.
        # @param [] activate Automatically activate the deployment when it is finished building.
        # @param [String] entrypoint Entrypoint File.
        # @param [String] commands Build Commands.
        #
        # @return [Deployment]
        def create_deployment(
            function_id:,
            code:,
            activate:,
            entrypoint: nil,
            commands: nil,
            on_progress: nil
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            if code.nil?
                raise Appwrite::Exception.new('Missing required parameter: "code"')
            end

            if activate.nil?
                raise Appwrite::Exception.new('Missing required parameter: "activate"')
            end

            api_path = '/functions/{functionId}/deployments'
                .gsub('{functionId}', @client.encode_path(function_id))

            api_params = {
                entrypoint: entrypoint,
                commands: commands,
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

        # Create a new build for an existing function deployment. This endpoint
        # allows you to rebuild a deployment with the updated function configuration,
        # including its entrypoint and build commands if they have been modified. The
        # build process will be queued and executed asynchronously. The original
        # deployment&#039;s code will be preserved and used for the new build.
        #
        # @param [String] function_id Function ID.
        # @param [String] deployment_id Deployment ID.
        # @param [String] build_id Build unique ID.
        #
        # @return [Deployment]
        def create_duplicate_deployment(
            function_id:,
            deployment_id:,
            build_id: nil
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            if deployment_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "deploymentId"')
            end

            api_path = '/functions/{functionId}/deployments/duplicate'
                .gsub('{functionId}', @client.encode_path(function_id))

            api_params = {
                deploymentId: deployment_id,
                buildId: build_id,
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
        # [listTemplates](https://appwrite.io/docs/products/functions/templates) to
        # find the template details.
        #
        # @param [String] function_id Function ID.
        # @param [String] repository Repository name of the template.
        # @param [String] owner The name of the owner of the template.
        # @param [String] root_directory Path to function code in the template repo.
        # @param [TemplateReferenceType] type Type for the reference provided. Can be commit, branch, or tag
        # @param [String] reference Reference value, can be a commit hash, branch name, or release tag
        # @param [] activate Automatically activate the deployment when it is finished building.
        #
        # @return [Deployment]
        def create_template_deployment(
            function_id:,
            repository:,
            owner:,
            root_directory:,
            type:,
            reference:,
            activate: nil
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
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

            api_path = '/functions/{functionId}/deployments/template'
                .gsub('{functionId}', @client.encode_path(function_id))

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

        # Create a deployment when a function is connected to VCS.
        #
        # This endpoint lets you create deployment from a branch, commit, or a tag.
        #
        # @param [String] function_id Function ID.
        # @param [VCSReferenceType] type Type of reference passed. Allowed values are: branch, commit
        # @param [String] reference VCS reference to create deployment from. Depending on type this can be: branch name, commit hash
        # @param [] activate Automatically activate the deployment when it is finished building.
        #
        # @return [Deployment]
        def create_vcs_deployment(
            function_id:,
            type:,
            reference:,
            activate: nil
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            if type.nil?
                raise Appwrite::Exception.new('Missing required parameter: "type"')
            end

            if reference.nil?
                raise Appwrite::Exception.new('Missing required parameter: "reference"')
            end

            api_path = '/functions/{functionId}/deployments/vcs'
                .gsub('{functionId}', @client.encode_path(function_id))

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

        # Get a function deployment by its unique ID.
        #
        # @param [String] function_id Function ID.
        # @param [String] deployment_id Deployment ID.
        #
        # @return [Deployment]
        def get_deployment(
            function_id:,
            deployment_id:
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            if deployment_id.nil? || deployment_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "deploymentId"')
            end

            api_path = '/functions/{functionId}/deployments/{deploymentId}'
                .gsub('{functionId}', @client.encode_path(function_id))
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

        # Delete a code deployment by its unique ID.
        #
        # @param [String] function_id Function ID.
        # @param [String] deployment_id Deployment ID.
        #
        # @return []
        def delete_deployment(
            function_id:,
            deployment_id:
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            if deployment_id.nil? || deployment_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "deploymentId"')
            end

            api_path = '/functions/{functionId}/deployments/{deploymentId}'
                .gsub('{functionId}', @client.encode_path(function_id))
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

        # Get a function deployment content by its unique ID. The endpoint response
        # return with a &#039;Content-Disposition: attachment&#039; header that tells the
        # browser to start downloading the file to user downloads directory.
        #
        # @param [String] function_id Function ID.
        # @param [String] deployment_id Deployment ID.
        # @param [DeploymentDownloadType] type Deployment file to download. Can be: &quot;source&quot;, &quot;output&quot;.
        # @param [String] token Presigned source-download token for accessing this deployment without a session (jobs-service).
        #
        # @return []
        def get_deployment_download(
            function_id:,
            deployment_id:,
            type: nil,
            token: nil
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            if deployment_id.nil? || deployment_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "deploymentId"')
            end

            api_path = '/functions/{functionId}/deployments/{deploymentId}/download'
                .gsub('{functionId}', @client.encode_path(function_id))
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

        # Cancel an ongoing function deployment build. If the build is already in
        # progress, it will be stopped and marked as canceled. If the build hasn&#039;t
        # started yet, it will be marked as canceled without executing. You cannot
        # cancel builds that have already completed (status &#039;ready&#039;) or failed. The
        # response includes the final build status and details.
        #
        # @param [String] function_id Function ID.
        # @param [String] deployment_id Deployment ID.
        #
        # @return [Deployment]
        def update_deployment_status(
            function_id:,
            deployment_id:
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            if deployment_id.nil? || deployment_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "deploymentId"')
            end

            api_path = '/functions/{functionId}/deployments/{deploymentId}/status'
                .gsub('{functionId}', @client.encode_path(function_id))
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

        # Get a list of all the current user function execution logs. You can use the
        # query params to filter your results.
        #
        # @param [String] function_id Function ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: trigger, status, responseStatusCode, duration, requestMethod, requestPath, deploymentId
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [ExecutionList]
        def list_executions(
            function_id:,
            queries: nil,
            total: nil
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            api_path = '/functions/{functionId}/executions'
                .gsub('{functionId}', @client.encode_path(function_id))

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

        # Trigger a function execution. The returned object will return you the
        # current execution status. You can ping the `Get Execution` endpoint to get
        # updates on the current execution status. Once this endpoint is called, your
        # function execution process will start asynchronously.
        #
        # @param [String] function_id Function ID.
        # @param [String] body HTTP body of execution. Default value is empty string.
        # @param [] async Execute code in the background. Default value is false.
        # @param [String] xpath HTTP path of execution. Path can include query params. Default value is /
        # @param [ExecutionMethod] method HTTP method of execution. Default value is POST.
        # @param [Hash] headers HTTP headers of execution. Defaults to empty.
        # @param [String] scheduled_at Scheduled execution time in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format. DateTime value must be in future with precision in minutes.
        #
        # @return [Execution]
        def create_execution(
            function_id:,
            body: nil,
            async: nil,
            xpath: nil,
            method: nil,
            headers: nil,
            scheduled_at: nil
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            api_path = '/functions/{functionId}/executions'
                .gsub('{functionId}', @client.encode_path(function_id))

            api_params = {
                body: body,
                async: async,
                path: xpath,
                method: method,
                headers: headers,
                scheduledAt: scheduled_at,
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
                response_type: Models::Execution
            )
        end

        # Get a function execution log by its unique ID.
        #
        # @param [String] function_id Function ID.
        # @param [String] execution_id Execution ID.
        #
        # @return [Execution]
        def get_execution(
            function_id:,
            execution_id:
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            if execution_id.nil? || execution_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "executionId"')
            end

            api_path = '/functions/{functionId}/executions/{executionId}'
                .gsub('{functionId}', @client.encode_path(function_id))
                .gsub('{executionId}', @client.encode_path(execution_id))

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

        # Delete a function execution by its unique ID.
        #
        # @param [String] function_id Function ID.
        # @param [String] execution_id Execution ID.
        #
        # @return []
        def delete_execution(
            function_id:,
            execution_id:
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            if execution_id.nil? || execution_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "executionId"')
            end

            api_path = '/functions/{functionId}/executions/{executionId}'
                .gsub('{functionId}', @client.encode_path(function_id))
                .gsub('{executionId}', @client.encode_path(execution_id))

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

        # Get a list of all variables of a specific function.
        #
        # @param [String] function_id Function unique ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: key, resourceType, resourceId, secret
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [VariableList]
        def list_variables(
            function_id:,
            queries: nil,
            total: nil
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            api_path = '/functions/{functionId}/variables'
                .gsub('{functionId}', @client.encode_path(function_id))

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

        # Create a new function environment variable. These variables can be accessed
        # in the function at runtime as environment variables.
        #
        # @param [String] function_id Function unique ID.
        # @param [String] variable_id Variable ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] key Variable key. Letters, digits and underscores only, must not start with a digit. Max length: 255 chars.
        # @param [String] value Variable value. Max length: 8192 chars.
        # @param [] secret Secret variables can be updated or deleted, but only functions can read them during build and runtime.
        # @param [String] description Optional description for the variable.
        #
        # @return [Variable]
        def create_variable(
            function_id:,
            variable_id:,
            key:,
            value:,
            secret: nil,
            description: nil
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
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

            api_path = '/functions/{functionId}/variables'
                .gsub('{functionId}', @client.encode_path(function_id))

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
        # @param [String] function_id Function unique ID.
        # @param [String] variable_id Variable unique ID.
        #
        # @return [Variable]
        def get_variable(
            function_id:,
            variable_id:
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            if variable_id.nil? || variable_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "variableId"')
            end

            api_path = '/functions/{functionId}/variables/{variableId}'
                .gsub('{functionId}', @client.encode_path(function_id))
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
        # @param [String] function_id Function unique ID.
        # @param [String] variable_id Variable unique ID.
        # @param [String] key Variable key. Letters, digits and underscores only, must not start with a digit. Max length: 255 chars.
        # @param [String] value Variable value. Max length: 8192 chars.
        # @param [] secret Secret variables can be updated or deleted, but only functions can read them during build and runtime.
        # @param [String] description Optional description for the variable.
        #
        # @return [Variable]
        def update_variable(
            function_id:,
            variable_id:,
            key: nil,
            value: nil,
            secret: nil,
            description: nil
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            if variable_id.nil? || variable_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "variableId"')
            end

            api_path = '/functions/{functionId}/variables/{variableId}'
                .gsub('{functionId}', @client.encode_path(function_id))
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
        # @param [String] function_id Function unique ID.
        # @param [String] variable_id Variable unique ID.
        #
        # @return []
        def delete_variable(
            function_id:,
            variable_id:
        )
            if function_id.nil? || function_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "functionId"')
            end

            if variable_id.nil? || variable_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "variableId"')
            end

            api_path = '/functions/{functionId}/variables/{variableId}'
                .gsub('{functionId}', @client.encode_path(function_id))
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
