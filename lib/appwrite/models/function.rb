# frozen_string_literal: true

module Appwrite
    module Models
        class Function
            attr_reader :id
            attr_reader :created_at
            attr_reader :updated_at
            attr_reader :execute
            attr_reader :name
            attr_reader :description
            attr_reader :enabled
            attr_reader :live
            attr_reader :logging
            attr_reader :runtime
            attr_reader :deployment_retention
            attr_reader :deployment_id
            attr_reader :deployment_created_at
            attr_reader :latest_deployment_id
            attr_reader :latest_deployment_created_at
            attr_reader :latest_deployment_status
            attr_reader :scopes
            attr_reader :vars
            attr_reader :events
            attr_reader :schedule
            attr_reader :interval
            attr_reader :timeout
            attr_reader :entrypoint
            attr_reader :commands
            attr_reader :framework
            attr_reader :version
            attr_reader :installation_id
            attr_reader :provider_repository_id
            attr_reader :provider_branch
            attr_reader :provider_root_directory
            attr_reader :provider_silent_mode
            attr_reader :provider_comments
            attr_reader :provider_deployments
            attr_reader :provider_statuses
            attr_reader :provider_branches
            attr_reader :provider_paths
            attr_reader :build_specification
            attr_reader :runtime_specification
            attr_reader :email_enabled

            def initialize(
                id:,
                created_at:,
                updated_at:,
                execute:,
                name:,
                description:,
                enabled:,
                live:,
                logging:,
                runtime:,
                deployment_retention:,
                deployment_id:,
                deployment_created_at:,
                latest_deployment_id:,
                latest_deployment_created_at:,
                latest_deployment_status:,
                scopes:,
                vars:,
                events:,
                schedule:,
                interval: 0,
                timeout:,
                entrypoint:,
                commands:,
                framework:,
                version:,
                installation_id:,
                provider_repository_id:,
                provider_branch:,
                provider_root_directory:,
                provider_silent_mode:,
                provider_comments:,
                provider_deployments:,
                provider_statuses:,
                provider_branches:,
                provider_paths:,
                build_specification:,
                runtime_specification:,
                email_enabled:
            )
                @id = id
                @created_at = created_at
                @updated_at = updated_at
                @execute = execute
                @name = name
                @description = description
                @enabled = enabled
                @live = live
                @logging = logging
                @runtime = runtime
                @deployment_retention = deployment_retention
                @deployment_id = deployment_id
                @deployment_created_at = deployment_created_at
                @latest_deployment_id = latest_deployment_id
                @latest_deployment_created_at = latest_deployment_created_at
                @latest_deployment_status = latest_deployment_status
                @scopes = scopes
                @vars = vars
                @events = events
                @schedule = schedule
                @interval = interval
                @timeout = timeout
                @entrypoint = entrypoint
                @commands = commands
                @framework = framework
                @version = version
                @installation_id = installation_id
                @provider_repository_id = provider_repository_id
                @provider_branch = provider_branch
                @provider_root_directory = provider_root_directory
                @provider_silent_mode = provider_silent_mode
                @provider_comments = provider_comments
                @provider_deployments = provider_deployments
                @provider_statuses = provider_statuses
                @provider_branches = provider_branches
                @provider_paths = provider_paths
                @build_specification = build_specification
                @runtime_specification = runtime_specification
                @email_enabled = email_enabled
            end

            def self.from(map:)
                map = { "$id" => "", "$createdAt" => "", "$updatedAt" => "", "execute" => [], "name" => "", "description" => "", "enabled" => true, "live" => true, "logging" => true, "runtime" => "", "deploymentRetention" => 0, "deploymentId" => "", "deploymentCreatedAt" => "", "latestDeploymentId" => "", "latestDeploymentCreatedAt" => "", "latestDeploymentStatus" => "", "scopes" => [], "vars" => [], "events" => [], "schedule" => "", "timeout" => 15, "entrypoint" => "", "commands" => "", "framework" => "", "version" => "v5", "installationId" => "", "providerRepositoryId" => "", "providerBranch" => "", "providerRootDirectory" => "", "providerSilentMode" => false, "providerComments" => true, "providerDeployments" => true, "providerStatuses" => true, "providerBranches" => [], "providerPaths" => [], "buildSpecification" => "s-1vcpu-512mb", "runtimeSpecification" => "s-1vcpu-512mb", "emailEnabled" => false }.merge(map)
                Function.new(
                    id: map["$id"],
                    created_at: map["$createdAt"],
                    updated_at: map["$updatedAt"],
                    execute: map["execute"],
                    name: map["name"],
                    description: map["description"],
                    enabled: map["enabled"],
                    live: map["live"],
                    logging: map["logging"],
                    runtime: map["runtime"],
                    deployment_retention: map["deploymentRetention"],
                    deployment_id: map["deploymentId"],
                    deployment_created_at: map["deploymentCreatedAt"],
                    latest_deployment_id: map["latestDeploymentId"],
                    latest_deployment_created_at: map["latestDeploymentCreatedAt"],
                    latest_deployment_status: map["latestDeploymentStatus"],
                    scopes: map["scopes"],
                    vars: map["vars"].map { |it| Variable.from(map: it) },
                    events: map["events"],
                    schedule: map["schedule"],
                    interval: map["interval"],
                    timeout: map["timeout"],
                    entrypoint: map["entrypoint"],
                    commands: map["commands"],
                    framework: map["framework"],
                    version: map["version"],
                    installation_id: map["installationId"],
                    provider_repository_id: map["providerRepositoryId"],
                    provider_branch: map["providerBranch"],
                    provider_root_directory: map["providerRootDirectory"],
                    provider_silent_mode: map["providerSilentMode"],
                    provider_comments: map["providerComments"],
                    provider_deployments: map["providerDeployments"],
                    provider_statuses: map["providerStatuses"],
                    provider_branches: map["providerBranches"],
                    provider_paths: map["providerPaths"],
                    build_specification: map["buildSpecification"],
                    runtime_specification: map["runtimeSpecification"],
                    email_enabled: map["emailEnabled"]
                )
            end

            def to_map
                {
                    "$id": @id,
                    "$createdAt": @created_at,
                    "$updatedAt": @updated_at,
                    "execute": @execute,
                    "name": @name,
                    "description": @description,
                    "enabled": @enabled,
                    "live": @live,
                    "logging": @logging,
                    "runtime": @runtime,
                    "deploymentRetention": @deployment_retention,
                    "deploymentId": @deployment_id,
                    "deploymentCreatedAt": @deployment_created_at,
                    "latestDeploymentId": @latest_deployment_id,
                    "latestDeploymentCreatedAt": @latest_deployment_created_at,
                    "latestDeploymentStatus": @latest_deployment_status,
                    "scopes": @scopes,
                    "vars": @vars.map { |it| it.to_map },
                    "events": @events,
                    "schedule": @schedule,
                    "interval": @interval,
                    "timeout": @timeout,
                    "entrypoint": @entrypoint,
                    "commands": @commands,
                    "framework": @framework,
                    "version": @version,
                    "installationId": @installation_id,
                    "providerRepositoryId": @provider_repository_id,
                    "providerBranch": @provider_branch,
                    "providerRootDirectory": @provider_root_directory,
                    "providerSilentMode": @provider_silent_mode,
                    "providerComments": @provider_comments,
                    "providerDeployments": @provider_deployments,
                    "providerStatuses": @provider_statuses,
                    "providerBranches": @provider_branches,
                    "providerPaths": @provider_paths,
                    "buildSpecification": @build_specification,
                    "runtimeSpecification": @runtime_specification,
                    "emailEnabled": @email_enabled
                }
            end
        end
    end
end
