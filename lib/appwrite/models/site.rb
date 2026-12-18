# frozen_string_literal: true

module Appwrite
    module Models
        class Site
            attr_reader :id
            attr_reader :created_at
            attr_reader :updated_at
            attr_reader :name
            attr_reader :description
            attr_reader :enabled
            attr_reader :live
            attr_reader :logging
            attr_reader :framework
            attr_reader :deployment_retention
            attr_reader :deployment_id
            attr_reader :deployment_created_at
            attr_reader :deployment_screenshot_light
            attr_reader :deployment_screenshot_dark
            attr_reader :latest_deployment_id
            attr_reader :latest_deployment_created_at
            attr_reader :latest_deployment_status
            attr_reader :scopes
            attr_reader :vars
            attr_reader :timeout
            attr_reader :install_command
            attr_reader :build_command
            attr_reader :start_command
            attr_reader :output_directory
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
            attr_reader :build_runtime
            attr_reader :adapter
            attr_reader :fallback_file
            attr_reader :analytics_enabled
            attr_reader :analytics_property_id

            def initialize(
                id:,
                created_at:,
                updated_at:,
                name:,
                description:,
                enabled:,
                live:,
                logging:,
                framework:,
                deployment_retention:,
                deployment_id:,
                deployment_created_at:,
                deployment_screenshot_light:,
                deployment_screenshot_dark:,
                latest_deployment_id:,
                latest_deployment_created_at:,
                latest_deployment_status:,
                scopes:,
                vars:,
                timeout:,
                install_command:,
                build_command:,
                start_command:,
                output_directory:,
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
                build_runtime:,
                adapter:,
                fallback_file:,
                analytics_enabled:,
                analytics_property_id:
            )
                @id = id
                @created_at = created_at
                @updated_at = updated_at
                @name = name
                @description = description
                @enabled = enabled
                @live = live
                @logging = logging
                @framework = framework
                @deployment_retention = deployment_retention
                @deployment_id = deployment_id
                @deployment_created_at = deployment_created_at
                @deployment_screenshot_light = deployment_screenshot_light
                @deployment_screenshot_dark = deployment_screenshot_dark
                @latest_deployment_id = latest_deployment_id
                @latest_deployment_created_at = latest_deployment_created_at
                @latest_deployment_status = latest_deployment_status
                @scopes = scopes
                @vars = vars
                @timeout = timeout
                @install_command = install_command
                @build_command = build_command
                @start_command = start_command
                @output_directory = output_directory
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
                @build_runtime = build_runtime
                @adapter = adapter
                @fallback_file = fallback_file
                @analytics_enabled = analytics_enabled
                @analytics_property_id = analytics_property_id
            end

            def self.from(map:)
                map = { "$id" => "", "$createdAt" => "", "$updatedAt" => "", "name" => "", "description" => "", "enabled" => true, "live" => true, "logging" => true, "framework" => "", "deploymentRetention" => 0, "deploymentId" => "", "deploymentCreatedAt" => "", "deploymentScreenshotLight" => "", "deploymentScreenshotDark" => "", "latestDeploymentId" => "", "latestDeploymentCreatedAt" => "", "latestDeploymentStatus" => "", "scopes" => [], "vars" => [], "timeout" => 15, "installCommand" => "", "buildCommand" => "", "startCommand" => "", "outputDirectory" => "", "installationId" => "", "providerRepositoryId" => "", "providerBranch" => "", "providerRootDirectory" => "", "providerSilentMode" => false, "providerComments" => true, "providerDeployments" => true, "providerStatuses" => true, "providerBranches" => [], "providerPaths" => [], "buildSpecification" => "s-1vcpu-512mb", "runtimeSpecification" => "s-1vcpu-512mb", "buildRuntime" => "", "analyticsEnabled" => false, "analyticsPropertyId" => "" }.merge(map)
                Site.new(
                    id: map["$id"],
                    created_at: map["$createdAt"],
                    updated_at: map["$updatedAt"],
                    name: map["name"],
                    description: map["description"],
                    enabled: map["enabled"],
                    live: map["live"],
                    logging: map["logging"],
                    framework: map["framework"],
                    deployment_retention: map["deploymentRetention"],
                    deployment_id: map["deploymentId"],
                    deployment_created_at: map["deploymentCreatedAt"],
                    deployment_screenshot_light: map["deploymentScreenshotLight"],
                    deployment_screenshot_dark: map["deploymentScreenshotDark"],
                    latest_deployment_id: map["latestDeploymentId"],
                    latest_deployment_created_at: map["latestDeploymentCreatedAt"],
                    latest_deployment_status: map["latestDeploymentStatus"],
                    scopes: map["scopes"],
                    vars: map["vars"].map { |it| Variable.from(map: it) },
                    timeout: map["timeout"],
                    install_command: map["installCommand"],
                    build_command: map["buildCommand"],
                    start_command: map["startCommand"],
                    output_directory: map["outputDirectory"],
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
                    build_runtime: map["buildRuntime"],
                    adapter: map["adapter"],
                    fallback_file: map["fallbackFile"],
                    analytics_enabled: map["analyticsEnabled"],
                    analytics_property_id: map["analyticsPropertyId"]
                )
            end

            def to_map
                {
                    "$id": @id,
                    "$createdAt": @created_at,
                    "$updatedAt": @updated_at,
                    "name": @name,
                    "description": @description,
                    "enabled": @enabled,
                    "live": @live,
                    "logging": @logging,
                    "framework": @framework,
                    "deploymentRetention": @deployment_retention,
                    "deploymentId": @deployment_id,
                    "deploymentCreatedAt": @deployment_created_at,
                    "deploymentScreenshotLight": @deployment_screenshot_light,
                    "deploymentScreenshotDark": @deployment_screenshot_dark,
                    "latestDeploymentId": @latest_deployment_id,
                    "latestDeploymentCreatedAt": @latest_deployment_created_at,
                    "latestDeploymentStatus": @latest_deployment_status,
                    "scopes": @scopes,
                    "vars": @vars.map { |it| it.to_map },
                    "timeout": @timeout,
                    "installCommand": @install_command,
                    "buildCommand": @build_command,
                    "startCommand": @start_command,
                    "outputDirectory": @output_directory,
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
                    "buildRuntime": @build_runtime,
                    "adapter": @adapter,
                    "fallbackFile": @fallback_file,
                    "analyticsEnabled": @analytics_enabled,
                    "analyticsPropertyId": @analytics_property_id
                }
            end
        end
    end
end
