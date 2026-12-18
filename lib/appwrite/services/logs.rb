# frozen_string_literal: true

module Appwrite
    class Logs < Service
        def initialize(client)
            @client = client
        end

        # List the log lines a resource wrote to stdout and stderr, newest first.
        # Leave out resourceType and resourceId to list every resource in the
        # project. Each row is stamped with the region that served it. Results are
        # limited to your plan&#039;s log retention.
        #
        # @param [String] resource_type Type of the resource that wrote the logs. Leave out, together with resourceId, to list logs from every resource in the project.
        # @param [String] resource_id ID of the resource that wrote the logs. Leave out, together with resourceType, to list logs from every resource in the project.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/databases#querying-documents). Maximum of 100 queries are allowed, each 4096 characters long. Functions and sites require a deploymentId equal filter. You may also filter on region, stream and timestamp, and on resourceType and resourceId when listing the whole project.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [RuntimeLogList]
        def list(
            resource_type: nil,
            resource_id: nil,
            queries: nil,
            total: nil
        )
            api_path = '/logs'

            api_params = {
                resourceType: resource_type,
                resourceId: resource_id,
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
                response_type: Models::RuntimeLogList
            )
        end

        # Get a log line by its unique ID. The log must belong to the given resource
        # and fall within your plan&#039;s log retention.
        #
        # @param [String] log_id Log ID.
        # @param [String] resource_type Type of the resource that wrote the log.
        # @param [String] resource_id ID of the resource that wrote the log.
        #
        # @return [RuntimeLog]
        def get(
            log_id:,
            resource_type:,
            resource_id:
        )
            if log_id.nil? || log_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "logId"')
            end

            if resource_type.nil?
                raise Appwrite::Exception.new('Missing required parameter: "resourceType"')
            end

            if resource_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "resourceId"')
            end

            api_path = '/logs/{logId}'
                .gsub('{logId}', @client.encode_path(log_id))

            api_params = {
                resourceType: resource_type,
                resourceId: resource_id,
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
                response_type: Models::RuntimeLog
            )
        end
    end
end
