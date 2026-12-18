# frozen_string_literal: true

module Appwrite
    class TablesDB < Service
        def initialize(client)
            @client = client
        end

        # Get a list of all databases from the current Appwrite project. You can use
        # the search parameter to filter your results.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following columns: name
        # @param [String] search Search term to filter your list results. Max length: 256 chars.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [DatabaseList]
        def list(
            queries: nil,
            search: nil,
            total: nil
        )
            api_path = '/tablesdb'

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
                response_type: Models::DatabaseList
            )
        end

        # Create a new Database.
        #
        #
        # @param [String] database_id Unique Id. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] name Database name. Max length: 128 chars.
        # @param [] enabled Is the database enabled? When set to &#039;disabled&#039;, users cannot access the database but Server SDKs with an API key can still read and write to the database. No data is lost when this is toggled.
        # @param [String] description Optional description for the database.
        # @param [String] specification Database specification. Defaults to `serverless`, which creates the database on the shared pool. Any other value provisions a dedicated database on that specification.
        # @param [Integer] replicas Number of high availability replicas (0-5) for the dedicated database backing this database. Requires a dedicated `specification`; must be 0 for a serverless database. High availability is enabled when greater than 0.
        # @param [String] sync_mode Replication sync mode for the dedicated database backing this database. Requires a dedicated `specification`; the mode is only in force once there is at least one replica. Allowed values: async, sync, quorum.
        #
        # @return [Database]
        def create(
            database_id:,
            name:,
            enabled: nil,
            description: nil,
            specification: nil,
            replicas: nil,
            sync_mode: nil
        )
            if database_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            api_path = '/tablesdb'

            api_params = {
                databaseId: database_id,
                name: name,
                enabled: enabled,
                description: description,
                specification: specification,
                replicas: replicas,
                syncMode: sync_mode,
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
                response_type: Models::Database
            )
        end

        # List the dedicated database specifications available on the current plan.
        # Each specification reports its resource limits, its own prices and overage
        # rates, and whether it is enabled for the organization.
        #
        #
        # @return [DedicatedDatabaseSpecificationList]
        def list_specifications()
            api_path = '/tablesdb/specifications'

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
                response_type: Models::DedicatedDatabaseSpecificationList
            )
        end

        # List transactions across all databases.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries).
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [TransactionList]
        def list_transactions(
            queries: nil,
            total: nil
        )
            api_path = '/tablesdb/transactions'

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
                response_type: Models::TransactionList
            )
        end

        # Create a new transaction.
        #
        # @param [Integer] ttl Seconds before the transaction expires.
        #
        # @return [Transaction]
        def create_transaction(
            ttl: nil
        )
            api_path = '/tablesdb/transactions'

            api_params = {
                ttl: ttl,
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
                response_type: Models::Transaction
            )
        end

        # Get a transaction by its unique ID.
        #
        # @param [String] transaction_id Transaction ID.
        #
        # @return [Transaction]
        def get_transaction(
            transaction_id:
        )
            if transaction_id.nil? || transaction_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "transactionId"')
            end

            api_path = '/tablesdb/transactions/{transactionId}'
                .gsub('{transactionId}', @client.encode_path(transaction_id))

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
                response_type: Models::Transaction
            )
        end

        # Update a transaction, to either commit or roll back its operations.
        #
        # @param [String] transaction_id Transaction ID.
        # @param [] commit Commit transaction?
        # @param [] rollback Rollback transaction?
        #
        # @return [Transaction]
        def update_transaction(
            transaction_id:,
            commit: nil,
            rollback: nil
        )
            if transaction_id.nil? || transaction_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "transactionId"')
            end

            api_path = '/tablesdb/transactions/{transactionId}'
                .gsub('{transactionId}', @client.encode_path(transaction_id))

            api_params = {
                commit: commit,
                rollback: rollback,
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
                response_type: Models::Transaction
            )
        end

        # Delete a transaction by its unique ID.
        #
        # @param [String] transaction_id Transaction ID.
        #
        # @return []
        def delete_transaction(
            transaction_id:
        )
            if transaction_id.nil? || transaction_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "transactionId"')
            end

            api_path = '/tablesdb/transactions/{transactionId}'
                .gsub('{transactionId}', @client.encode_path(transaction_id))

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

        # Create multiple operations in a single transaction.
        #
        # @param [String] transaction_id Transaction ID.
        # @param [Array] operations Array of staged operations.
        #
        # @return [Transaction]
        def create_operations(
            transaction_id:,
            operations: nil
        )
            if transaction_id.nil? || transaction_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "transactionId"')
            end

            api_path = '/tablesdb/transactions/{transactionId}/operations'
                .gsub('{transactionId}', @client.encode_path(transaction_id))

            api_params = {
                operations: operations,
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
                response_type: Models::Transaction
            )
        end

        # Get a database by its unique ID. This endpoint response returns a JSON
        # object with the database metadata.
        #
        # @param [String] database_id Database ID.
        #
        # @return [Database]
        def get(
            database_id:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            api_path = '/tablesdb/{databaseId}'
                .gsub('{databaseId}', @client.encode_path(database_id))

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
                response_type: Models::Database
            )
        end

        # Update a database by its unique ID.
        #
        # @param [String] database_id Database ID.
        # @param [String] name Database name. Max length: 128 chars.
        # @param [] enabled Is database enabled? When set to &#039;disabled&#039;, users cannot access the database but Server SDKs with an API key can still read and write to the database. No data is lost when this is toggled. By default, the current setting is kept.
        # @param [String] description Optional description for the database.
        # @param [String] specification Database specification. Resizing between dedicated specifications changes cpu, memory, storage and the connection ceiling via a rolling cutover with zero downtime. Moving a `serverless` database onto a dedicated specification is a data migration, not a resize.
        # @param [Integer] replicas Number of high availability replicas (0-5) for the dedicated database backing this database. Only valid when the database is backed by a dedicated specification. High availability is enabled when greater than 0.
        # @param [String] sync_mode Replication sync mode for the dedicated database backing this database. Only valid when the database is backed by a dedicated specification; the mode is only in force once there is at least one replica. Allowed values: async, sync, quorum.
        #
        # @return [Database]
        def update(
            database_id:,
            name: nil,
            enabled: nil,
            description: nil,
            specification: nil,
            replicas: nil,
            sync_mode: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            api_path = '/tablesdb/{databaseId}'
                .gsub('{databaseId}', @client.encode_path(database_id))

            api_params = {
                name: name,
                enabled: enabled,
                description: description,
                specification: specification,
                replicas: replicas,
                syncMode: sync_mode,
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
                response_type: Models::Database
            )
        end

        # Delete a database by its unique ID. Only API keys with with databases.write
        # scope can delete a database.
        #
        # @param [String] database_id Database ID.
        #
        # @return []
        def delete(
            database_id:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            api_path = '/tablesdb/{databaseId}'
                .gsub('{databaseId}', @client.encode_path(database_id))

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

        # Trigger a manual failover for a dedicated database with high availability
        # enabled. Promotes a replica to primary. The failover runs asynchronously;
        # poll the database document for status updates. A database left
        # mid-operation also accepts this call as a repair once nothing is driving
        # the operation it is stuck in. Repairing a failover that did not finish, a
        # `failed` database, a stranded upgrade or migrate, or a stranded compute
        # resize additionally requires `targetReplicaId` to name the member to
        # promote, because the default target may be the member that operation
        # already promoted.
        #
        # @param [String] database_id Database ID.
        # @param [String] target_replica_id Target replica ID to promote. If not specified, the healthiest replica is selected.
        #
        # @return [DedicatedDatabase]
        def create_failover(
            database_id:,
            target_replica_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            api_path = '/tablesdb/{databaseId}/failovers'
                .gsub('{databaseId}', @client.encode_path(database_id))

            api_params = {
                targetReplicaId: target_replica_id,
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
                response_type: Models::DedicatedDatabase
            )
        end

        # List the dedicated migrations for a TablesDB database. A database has at
        # most one in-flight migration.
        #
        # @param [String] database_id Database ID.
        #
        # @return [DatabaseMigrationList]
        def list_migrations(
            database_id:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            api_path = '/tablesdb/{databaseId}/migrations'
                .gsub('{databaseId}', @client.encode_path(database_id))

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
                response_type: Models::DatabaseMigrationList
            )
        end

        # Start migrating a serverless TablesDB database onto a dedicated MySQL
        # compute. Data is copied to the target while the source stays live. Reads
        # continue throughout. Row writes are held for up to a few seconds while
        # routing switches to the dedicated compute and are never refused; a write
        # the switch has not absorbed within that hold proceeds and is carried across
        # to the dedicated compute. Schema changes (tables, columns, indexes) are
        # refused from creation until the cutover completes, and resume once the
        # migration is `soaking`.
        #
        # @param [String] database_id Database ID.
        # @param [String] specification Dedicated compute specification to provision as the migration target (e.g. s-2vcpu-4gb). The migration always targets a dedicated compute, so `serverless` is not accepted.
        # @param [] auto_cutover Whether to cut over automatically once the copy is verified. When disabled the migration parks at ready_to_cutover and holds there until the cutover is performed manually.
        #
        # @return [DatabaseMigration]
        def create_migration(
            database_id:,
            specification:,
            auto_cutover: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if specification.nil?
                raise Appwrite::Exception.new('Missing required parameter: "specification"')
            end

            api_path = '/tablesdb/{databaseId}/migrations'
                .gsub('{databaseId}', @client.encode_path(database_id))

            api_params = {
                specification: specification,
                autoCutover: auto_cutover,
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
                response_type: Models::DatabaseMigration
            )
        end

        # Get a single dedicated migration for a TablesDB database by its ID.
        #
        # @param [String] database_id Database ID.
        # @param [String] migration_id Migration ID.
        #
        # @return [DatabaseMigration]
        def get_migration(
            database_id:,
            migration_id:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if migration_id.nil? || migration_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "migrationId"')
            end

            api_path = '/tablesdb/{databaseId}/migrations/{migrationId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{migrationId}', @client.encode_path(migration_id))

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
                response_type: Models::DatabaseMigration
            )
        end

        # Abort an in-flight TablesDB dedicated migration. Only allowed before
        # cutover; once the migration has cut over it cannot be aborted.
        #
        # @param [String] database_id Database ID.
        # @param [String] migration_id Migration ID.
        #
        # @return []
        def delete_migration(
            database_id:,
            migration_id:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if migration_id.nil? || migration_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "migrationId"')
            end

            api_path = '/tablesdb/{databaseId}/migrations/{migrationId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{migrationId}', @client.encode_path(migration_id))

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

        # Cut a verified TablesDB migration over to its dedicated compute. Only
        # applies to a migration created with `autoCutover` disabled, which waits at
        # `ready_to_cutover` until this is called. The routing flip happens shortly
        # after this returns. Reads are unaffected; row writes are held for up to a
        # few seconds while it lands and are never refused; a write the flip has not
        # absorbed within that hold proceeds and is carried across to the dedicated
        # compute. One call buys one attempt: a cutover that fails a check returns
        # the migration to `verifying` and parks it again, so call this once more to
        # retry.
        #
        # @param [String] database_id Database ID.
        # @param [String] migration_id Migration ID.
        #
        # @return [DatabaseMigration]
        def create_cutover(
            database_id:,
            migration_id:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if migration_id.nil? || migration_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "migrationId"')
            end

            api_path = '/tablesdb/{databaseId}/migrations/{migrationId}/cutovers'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{migrationId}', @client.encode_path(migration_id))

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
                response_type: Models::DatabaseMigration
            )
        end

        # List the lifecycle operations recorded for a dedicated database, newest
        # first. Every provision, update, restore, backup and replication action is
        # recorded here with its outcome, including an attempt that was abandoned
        # because another worker took over the database.
        #
        # @param [String] database_id Database ID.
        # @param [String] status Filter by operation status.
        # @param [Integer] limit Maximum number of operations to return.
        # @param [Integer] offset Number of operations to skip.
        #
        # @return [DedicatedDatabaseOperationList]
        def list_operations(
            database_id:,
            status: nil,
            limit: nil,
            offset: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            api_path = '/tablesdb/{databaseId}/operations'
                .gsub('{databaseId}', @client.encode_path(database_id))

            api_params = {
                status: status,
                limit: limit,
                offset: offset,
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
                response_type: Models::DedicatedDatabaseOperationList
            )
        end

        # Get high availability status for a dedicated database. Returns replica
        # statuses, replication lag, and sync mode.
        #
        # @param [String] database_id Database ID.
        #
        # @return [DedicatedDatabaseReplicas]
        def get_replicas(
            database_id:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            api_path = '/tablesdb/{databaseId}/replicas'
                .gsub('{databaseId}', @client.encode_path(database_id))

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
                response_type: Models::DedicatedDatabaseReplicas
            )
        end

        # Get real-time health and status information for a dedicated database.
        # Returns health status, readiness, uptime, connection info, replica status,
        # and volume information.
        #
        # @param [String] database_id Database ID.
        #
        # @return [DatabaseStatus]
        def get_status(
            database_id:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            api_path = '/tablesdb/{databaseId}/status'
                .gsub('{databaseId}', @client.encode_path(database_id))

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
                response_type: Models::DatabaseStatus
            )
        end

        # Get a list of all tables that belong to the provided databaseId. You can
        # use the search parameter to filter your results.
        #
        # @param [String] database_id Database ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following columns: name, enabled, rowSecurity
        # @param [String] search Search term to filter your list results. Max length: 256 chars.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [TableList]
        def list_tables(
            database_id:,
            queries: nil,
            search: nil,
            total: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            api_path = '/tablesdb/{databaseId}/tables'
                .gsub('{databaseId}', @client.encode_path(database_id))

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
                response_type: Models::TableList
            )
        end

        # Create a new Table. Before using this route, you should create a new
        # database resource using either a [server
        # integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
        # API or directly from your database console.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Unique Id. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] name Table name. Max length: 128 chars.
        # @param [Array] permissions An array of permissions strings. By default, no user is granted with any permissions. [Learn more about permissions](https://appwrite.io/docs/permissions).
        # @param [] row_security Enables configuring permissions for individual rows. A user needs one of row or table level permissions to access a row. [Learn more about permissions](https://appwrite.io/docs/permissions).
        # @param [] enabled Is table enabled? When set to &#039;disabled&#039;, users cannot access the table but Server SDKs with and API key can still read and write to the table. No data is lost when this is toggled.
        # @param [Array] columns Array of column definitions to create. Each column should contain: key (string), type (string: string, varchar, text, mediumtext, longtext, integer, bigint, double, boolean, datetime, point, linestring, polygon, email, url, ip, enum), size (integer, required for string and varchar types), required (boolean, optional), default (mixed, optional), array (boolean, optional), and type-specific options.
        # @param [Array] indexes Array of index definitions to create. Each index should contain: key (string), type (string: key, fulltext, unique, spatial, trigram), attributes (array of column keys), orders (array of ASC/DESC, optional), and lengths (array of integers, optional).
        # @param [String] description Optional description for the table.
        #
        # @return [Table]
        def create_table(
            database_id:,
            table_id:,
            name:,
            permissions: nil,
            row_security: nil,
            enabled: nil,
            columns: nil,
            indexes: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            api_path = '/tablesdb/{databaseId}/tables'
                .gsub('{databaseId}', @client.encode_path(database_id))

            api_params = {
                tableId: table_id,
                name: name,
                permissions: permissions,
                rowSecurity: row_security,
                enabled: enabled,
                columns: columns,
                indexes: indexes,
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
                response_type: Models::Table
            )
        end

        # Get a table by its unique ID. This endpoint response returns a JSON object
        # with the table metadata.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        #
        # @return [Table]
        def get_table(
            database_id:,
            table_id:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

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
                response_type: Models::Table
            )
        end

        # Update a table by its unique ID.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] name Table name. Max length: 128 chars.
        # @param [Array] permissions An array of permission strings. By default, the current permissions are inherited. [Learn more about permissions](https://appwrite.io/docs/permissions).
        # @param [] row_security Enables configuring permissions for individual rows. A user needs one of row or table-level permissions to access a row. [Learn more about permissions](https://appwrite.io/docs/permissions).
        # @param [] enabled Is table enabled? When set to &#039;disabled&#039;, users cannot access the table but Server SDKs with and API key can still read and write to the table. No data is lost when this is toggled.
        # @param [] purge When true, purge all cached list responses for this table as part of the update. Use this to force readers to see fresh data immediately instead of waiting for the cache TTL to expire.
        # @param [String] description Optional description for the table.
        #
        # @return [Table]
        def update_table(
            database_id:,
            table_id:,
            name: nil,
            permissions: nil,
            row_security: nil,
            enabled: nil,
            purge: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                name: name,
                permissions: permissions,
                rowSecurity: row_security,
                enabled: enabled,
                purge: purge,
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
                response_type: Models::Table
            )
        end

        # Delete a table by its unique ID. Only users with write permissions have
        # access to delete this resource.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        #
        # @return []
        def delete_table(
            database_id:,
            table_id:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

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

        # List columns in the table.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following columns: key, type, size, required, array, status, error
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [ColumnList]
        def list_columns(
            database_id:,
            table_id:,
            queries: nil,
            total: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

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
                response_type: Models::ColumnList
            )
        end

        # Create a bigint column. Optionally, minimum and maximum values can be
        # provided.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [Integer] min Minimum value
        # @param [Integer] max Maximum value
        # @param [Integer] default Default value. Cannot be set when column is required.
        # @param [] array Is column an array?
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnBigint]
        def create_big_int_column(
            database_id:,
            table_id:,
            key:,
            required:,
            min: nil,
            max: nil,
            default: nil,
            array: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/bigint'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                required: required,
                min: min,
                max: max,
                default: default,
                array: array,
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
                response_type: Models::ColumnBigint
            )
        end

        # Update a bigint column. Changing the `default` value will not update
        # already existing rows.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [Integer] default Default value. Cannot be set when column is required.
        # @param [Integer] min Minimum value
        # @param [Integer] max Maximum value
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnBigint]
        def update_big_int_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default:,
            min: nil,
            max: nil,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            if default.nil?
                raise Appwrite::Exception.new('Missing required parameter: "default"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/bigint/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                min: min,
                max: max,
                default: default,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnBigint
            )
        end

        # Create a boolean column.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [] default Default value for column when not provided. Cannot be set when column is required.
        # @param [] array Is column an array?
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnBoolean]
        def create_boolean_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default: nil,
            array: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/boolean'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                required: required,
                default: default,
                array: array,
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
                response_type: Models::ColumnBoolean
            )
        end

        # Update a boolean column. Changing the `default` value will not update
        # already existing rows.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [] default Default value for column when not provided. Cannot be set when column is required.
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnBoolean]
        def update_boolean_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            if default.nil?
                raise Appwrite::Exception.new('Missing required parameter: "default"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/boolean/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                default: default,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnBoolean
            )
        end

        # Create a date time column according to the ISO 8601 standard.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value for the column in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format. Cannot be set when column is required.
        # @param [] array Is column an array?
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnDatetime]
        def create_datetime_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default: nil,
            array: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/datetime'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                required: required,
                default: default,
                array: array,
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
                response_type: Models::ColumnDatetime
            )
        end

        # Update a date time column. Changing the `default` value will not update
        # already existing rows.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnDatetime]
        def update_datetime_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            if default.nil?
                raise Appwrite::Exception.new('Missing required parameter: "default"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/datetime/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                default: default,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnDatetime
            )
        end

        # Create an email column.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [] array Is column an array?
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnEmail]
        def create_email_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default: nil,
            array: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/email'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                required: required,
                default: default,
                array: array,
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
                response_type: Models::ColumnEmail
            )
        end

        # Update an email column. Changing the `default` value will not update
        # already existing rows.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnEmail]
        def update_email_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            if default.nil?
                raise Appwrite::Exception.new('Missing required parameter: "default"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/email/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                default: default,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnEmail
            )
        end

        # Create an enumeration column. The `elements` param acts as a white-list of
        # accepted values for this column.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [Array] elements Array of enum values.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [] array Is column an array?
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnEnum]
        def create_enum_column(
            database_id:,
            table_id:,
            key:,
            elements:,
            required:,
            default: nil,
            array: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if elements.nil?
                raise Appwrite::Exception.new('Missing required parameter: "elements"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/enum'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                elements: elements,
                required: required,
                default: default,
                array: array,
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
                response_type: Models::ColumnEnum
            )
        end

        # Update an enum column. Changing the `default` value will not update already
        # existing rows.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [Array] elements Updated list of enum values.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnEnum]
        def update_enum_column(
            database_id:,
            table_id:,
            key:,
            elements:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if elements.nil?
                raise Appwrite::Exception.new('Missing required parameter: "elements"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            if default.nil?
                raise Appwrite::Exception.new('Missing required parameter: "default"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/enum/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                elements: elements,
                required: required,
                default: default,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnEnum
            )
        end

        # Create a float column. Optionally, minimum and maximum values can be
        # provided.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [Float] min Minimum value
        # @param [Float] max Maximum value
        # @param [Float] default Default value. Cannot be set when required.
        # @param [] array Is column an array?
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnFloat]
        def create_float_column(
            database_id:,
            table_id:,
            key:,
            required:,
            min: nil,
            max: nil,
            default: nil,
            array: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/float'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                required: required,
                min: min,
                max: max,
                default: default,
                array: array,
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
                response_type: Models::ColumnFloat
            )
        end

        # Update a float column. Changing the `default` value will not update already
        # existing rows.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [Float] default Default value. Cannot be set when required.
        # @param [Float] min Minimum value
        # @param [Float] max Maximum value
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnFloat]
        def update_float_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default:,
            min: nil,
            max: nil,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            if default.nil?
                raise Appwrite::Exception.new('Missing required parameter: "default"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/float/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                min: min,
                max: max,
                default: default,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnFloat
            )
        end

        # Create an integer column. Optionally, minimum and maximum values can be
        # provided.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [Integer] min Minimum value
        # @param [Integer] max Maximum value
        # @param [Integer] default Default value. Cannot be set when column is required.
        # @param [] array Is column an array?
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnInteger]
        def create_integer_column(
            database_id:,
            table_id:,
            key:,
            required:,
            min: nil,
            max: nil,
            default: nil,
            array: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/integer'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                required: required,
                min: min,
                max: max,
                default: default,
                array: array,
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
                response_type: Models::ColumnInteger
            )
        end

        # Update an integer column. Changing the `default` value will not update
        # already existing rows.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [Integer] default Default value. Cannot be set when column is required.
        # @param [Integer] min Minimum value
        # @param [Integer] max Maximum value
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnInteger]
        def update_integer_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default:,
            min: nil,
            max: nil,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            if default.nil?
                raise Appwrite::Exception.new('Missing required parameter: "default"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/integer/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                min: min,
                max: max,
                default: default,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnInteger
            )
        end

        # Create IP address column.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value. Cannot be set when column is required.
        # @param [] array Is column an array?
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnIp]
        def create_ip_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default: nil,
            array: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/ip'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                required: required,
                default: default,
                array: array,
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
                response_type: Models::ColumnIp
            )
        end

        # Update an ip column. Changing the `default` value will not update already
        # existing rows.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value. Cannot be set when column is required.
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnIp]
        def update_ip_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            if default.nil?
                raise Appwrite::Exception.new('Missing required parameter: "default"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/ip/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                default: default,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnIp
            )
        end

        # Create a geometric line column.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the TablesDB service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [Array] default Default value for column when not provided, two-dimensional array of coordinate pairs, [[longitude, latitude], [longitude, latitude], …], listing the vertices of the line in order. Cannot be set when column is required.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnLine]
        def create_line_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/line'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                required: required,
                default: default,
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
                response_type: Models::ColumnLine
            )
        end

        # Update a line column. Changing the `default` value will not update already
        # existing rows.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the TablesDB service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [Array] default Default value for column when not provided, two-dimensional array of coordinate pairs, [[longitude, latitude], [longitude, latitude], …], listing the vertices of the line in order. Cannot be set when column is required.
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnLine]
        def update_line_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default: nil,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/line/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                default: default,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnLine
            )
        end

        # Create a longtext column.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [] array Is column an array?
        # @param [] encrypt Toggle encryption for the column. Encryption enhances security by not storing any plain text values in the database. However, encrypted columns cannot be queried.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnLongtext]
        def create_longtext_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default: nil,
            array: nil,
            encrypt: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/longtext'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                required: required,
                default: default,
                array: array,
                encrypt: encrypt,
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
                response_type: Models::ColumnLongtext
            )
        end

        # Update a longtext column. Changing the `default` value will not update
        # already existing rows.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnLongtext]
        def update_longtext_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            if default.nil?
                raise Appwrite::Exception.new('Missing required parameter: "default"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/longtext/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                default: default,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnLongtext
            )
        end

        # Create a mediumtext column.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [] array Is column an array?
        # @param [] encrypt Toggle encryption for the column. Encryption enhances security by not storing any plain text values in the database. However, encrypted columns cannot be queried.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnMediumtext]
        def create_mediumtext_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default: nil,
            array: nil,
            encrypt: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/mediumtext'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                required: required,
                default: default,
                array: array,
                encrypt: encrypt,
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
                response_type: Models::ColumnMediumtext
            )
        end

        # Update a mediumtext column. Changing the `default` value will not update
        # already existing rows.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnMediumtext]
        def update_mediumtext_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            if default.nil?
                raise Appwrite::Exception.new('Missing required parameter: "default"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/mediumtext/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                default: default,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnMediumtext
            )
        end

        # Create a geometric point column.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the TablesDB service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [Array] default Default value for column when not provided, array of two numbers [longitude, latitude], representing a single coordinate. Cannot be set when column is required.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnPoint]
        def create_point_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/point'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                required: required,
                default: default,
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
                response_type: Models::ColumnPoint
            )
        end

        # Update a point column. Changing the `default` value will not update already
        # existing rows.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the TablesDB service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [Array] default Default value for column when not provided, array of two numbers [longitude, latitude], representing a single coordinate. Cannot be set when column is required.
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnPoint]
        def update_point_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default: nil,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/point/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                default: default,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnPoint
            )
        end

        # Create a geometric polygon column.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the TablesDB service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [Array] default Default value for column when not provided, three-dimensional array where the outer array holds one or more linear rings, [[[longitude, latitude], …], …], the first ring is the exterior boundary, any additional rings are interior holes, and each ring must start and end with the same coordinate pair. Cannot be set when column is required.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnPolygon]
        def create_polygon_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/polygon'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                required: required,
                default: default,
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
                response_type: Models::ColumnPolygon
            )
        end

        # Update a polygon column. Changing the `default` value will not update
        # already existing rows.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the TablesDB service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [Array] default Default value for column when not provided, three-dimensional array where the outer array holds one or more linear rings, [[[longitude, latitude], …], …], the first ring is the exterior boundary, any additional rings are interior holes, and each ring must start and end with the same coordinate pair. Cannot be set when column is required.
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnPolygon]
        def update_polygon_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default: nil,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/polygon/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                default: default,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnPolygon
            )
        end

        # Create relationship column. [Learn more about relationship
        # columns](https://appwrite.io/docs/databases-relationships#relationship-columns).
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] related_table_id Related Table ID.
        # @param [RelationshipType] type Relationship type. Possible values are: oneToOne, oneToMany, manyToOne, manyToMany.
        # @param [] two_way Is Two Way?
        # @param [String] key Column Key.
        # @param [String] two_way_key Two Way Column Key.
        # @param [RelationMutate] on_delete Delete constraint. Possible values are: cascade, restrict, setNull.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnRelationship]
        def create_relationship_column(
            database_id:,
            table_id:,
            related_table_id:,
            type:,
            two_way: nil,
            key: nil,
            two_way_key: nil,
            on_delete: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if related_table_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "relatedTableId"')
            end

            if type.nil?
                raise Appwrite::Exception.new('Missing required parameter: "type"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/relationship'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                relatedTableId: related_table_id,
                type: type,
                twoWay: two_way,
                key: key,
                twoWayKey: two_way_key,
                onDelete: on_delete,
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
                response_type: Models::ColumnRelationship
            )
        end

        # Update relationship column. [Learn more about relationship
        # columns](https://appwrite.io/docs/databases-relationships#relationship-columns).
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [RelationMutate] on_delete Delete constraint. Possible values are: cascade, restrict, setNull.
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnRelationship]
        def update_relationship_column(
            database_id:,
            table_id:,
            key:,
            on_delete: nil,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/relationship/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                onDelete: on_delete,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnRelationship
            )
        end

        #
        # @deprecated This API has been deprecated since 1.9.0. Please use `TablesDB.createTextColumn` instead.
        #
        # Create a string column.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [Integer] size Column size for text columns, in number of characters.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [] array Is column an array?
        # @param [] encrypt Toggle encryption for the column. Encryption enhances security by not storing any plain text values in the database. However, encrypted columns cannot be queried.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnString]
        def create_string_column(
            database_id:,
            table_id:,
            key:,
            size:,
            required:,
            default: nil,
            array: nil,
            encrypt: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if size.nil?
                raise Appwrite::Exception.new('Missing required parameter: "size"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/string'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                size: size,
                required: required,
                default: default,
                array: array,
                encrypt: encrypt,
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
                response_type: Models::ColumnString
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateTextColumn` instead.
        #
        # Update a string column. Changing the `default` value will not update
        # already existing rows.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [Integer] size Maximum size of the string column.
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnString]
        def update_string_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default:,
            size: nil,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            if default.nil?
                raise Appwrite::Exception.new('Missing required parameter: "default"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/string/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                default: default,
                size: size,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnString
            )
        end

        # Create a text column.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [] array Is column an array?
        # @param [] encrypt Toggle encryption for the column. Encryption enhances security by not storing any plain text values in the database. However, encrypted columns cannot be queried.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnText]
        def create_text_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default: nil,
            array: nil,
            encrypt: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/text'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                required: required,
                default: default,
                array: array,
                encrypt: encrypt,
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
                response_type: Models::ColumnText
            )
        end

        # Update a text column. Changing the `default` value will not update already
        # existing rows.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnText]
        def update_text_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            if default.nil?
                raise Appwrite::Exception.new('Missing required parameter: "default"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/text/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                default: default,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnText
            )
        end

        # Create a URL column.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [] array Is column an array?
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnUrl]
        def create_url_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default: nil,
            array: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/url'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                required: required,
                default: default,
                array: array,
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
                response_type: Models::ColumnUrl
            )
        end

        # Update an url column. Changing the `default` value will not update already
        # existing rows.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnUrl]
        def update_url_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            if default.nil?
                raise Appwrite::Exception.new('Missing required parameter: "default"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/url/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                default: default,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnUrl
            )
        end

        # Create a varchar column.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [Integer] size Column size for varchar columns, in number of characters. Maximum size is 16381.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [] array Is column an array?
        # @param [] encrypt Toggle encryption for the column. Encryption enhances security by not storing any plain text values in the database. However, encrypted columns cannot be queried.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnVarchar]
        def create_varchar_column(
            database_id:,
            table_id:,
            key:,
            size:,
            required:,
            default: nil,
            array: nil,
            encrypt: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if size.nil?
                raise Appwrite::Exception.new('Missing required parameter: "size"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/varchar'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                size: size,
                required: required,
                default: default,
                array: array,
                encrypt: encrypt,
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
                response_type: Models::ColumnVarchar
            )
        end

        # Update a varchar column. Changing the `default` value will not update
        # already existing rows.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Column Key.
        # @param [] required Is column required?
        # @param [String] default Default value for column when not provided. Cannot be set when column is required.
        # @param [Integer] size Maximum size of the varchar column.
        # @param [String] new_key New Column Key.
        # @param [String] description Optional description for the column.
        #
        # @return [ColumnVarchar]
        def update_varchar_column(
            database_id:,
            table_id:,
            key:,
            required:,
            default:,
            size: nil,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            if default.nil?
                raise Appwrite::Exception.new('Missing required parameter: "default"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/varchar/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

            api_params = {
                required: required,
                default: default,
                size: size,
                newKey: new_key,
                description: description,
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
                response_type: Models::ColumnVarchar
            )
        end

        # Get column by ID.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        #
        # @return [ColumnBoolean, ColumnBigint, ColumnInteger, ColumnFloat, ColumnEmail, ColumnEnum, ColumnUrl, ColumnIp, ColumnDatetime, ColumnRelationship, ColumnPoint, ColumnLine, ColumnPolygon, ColumnVarchar, ColumnText, ColumnMediumtext, ColumnLongtext, ColumnString]
        def get_column(
            database_id:,
            table_id:,
            key:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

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

            if response['type'] == 'string' && response['format'] == 'email'

                return Models::ColumnEmail.from(map: response)
            end

            if response['type'] == 'string' && response['format'] == 'enum'

                return Models::ColumnEnum.from(map: response)
            end

            if response['type'] == 'string' && response['format'] == 'url'

                return Models::ColumnUrl.from(map: response)
            end

            if response['type'] == 'string' && response['format'] == 'ip'

                return Models::ColumnIp.from(map: response)
            end

            if response['type'] == 'boolean'

                return Models::ColumnBoolean.from(map: response)
            end

            if response['type'] == 'bigint'

                return Models::ColumnBigint.from(map: response)
            end

            if response['type'] == 'integer'

                return Models::ColumnInteger.from(map: response)
            end

            if response['type'] == 'double'

                return Models::ColumnFloat.from(map: response)
            end

            if response['type'] == 'datetime'

                return Models::ColumnDatetime.from(map: response)
            end

            if response['type'] == 'relationship'

                return Models::ColumnRelationship.from(map: response)
            end

            if response['type'] == 'point'

                return Models::ColumnPoint.from(map: response)
            end

            if response['type'] == 'linestring'

                return Models::ColumnLine.from(map: response)
            end

            if response['type'] == 'polygon'

                return Models::ColumnPolygon.from(map: response)
            end

            if response['type'] == 'varchar'

                return Models::ColumnVarchar.from(map: response)
            end

            if response['type'] == 'text'

                return Models::ColumnText.from(map: response)
            end

            if response['type'] == 'mediumtext'

                return Models::ColumnMediumtext.from(map: response)
            end

            if response['type'] == 'longtext'

                return Models::ColumnLongtext.from(map: response)
            end

            if response['type'] == 'string'

                return Models::ColumnString.from(map: response)
            end

            raise Exception, "Unable to match response to any expected response model"
        end

        # Deletes a column.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] key Column Key.
        #
        # @return []
        def delete_column(
            database_id:,
            table_id:,
            key:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/columns/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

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

        # List indexes on the table.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following columns: key, type, status, attributes, error
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [ColumnIndexList]
        def list_indexes(
            database_id:,
            table_id:,
            queries: nil,
            total: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/indexes'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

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
                response_type: Models::ColumnIndexList
            )
        end

        # Creates an index on the columns listed. Your index should include all the
        # columns you will query in a single request.
        # Type can be `key`, `fulltext`, `unique`, `spatial`, or `trigram`. `trigram`
        # is only available on PostgreSQL and lets `contains`, `startsWith`, and
        # `endsWith` queries on string columns use an index.
        # Relationship columns can be indexed only on the side that stores the
        # related ID on this table: either side of a one-to-one, the parent side of a
        # many-to-one, or the child side of a one-to-many. Many-to-many
        # relationships, the parent side of a one-to-many, and the child side of a
        # many-to-one store nothing on this table and cannot be indexed.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Index Key.
        # @param [TablesDBIndexType] type Index type.
        # @param [Array] columns Array of columns to index. Maximum of 100 columns are allowed, each 32 characters long.
        # @param [Array] orders Array of index orders. Maximum of 100 orders are allowed.
        # @param [Array] lengths Length of index. Maximum of 100
        # @param [String] description Optional description for the index.
        #
        # @return [ColumnIndex]
        def create_index(
            database_id:,
            table_id:,
            key:,
            type:,
            columns:,
            orders: nil,
            lengths: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if type.nil?
                raise Appwrite::Exception.new('Missing required parameter: "type"')
            end

            if columns.nil?
                raise Appwrite::Exception.new('Missing required parameter: "columns"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/indexes'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                key: key,
                type: type,
                columns: columns,
                orders: orders,
                lengths: lengths,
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
                response_type: Models::ColumnIndex
            )
        end

        # Get index by ID.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Index Key.
        #
        # @return [ColumnIndex]
        def get_index(
            database_id:,
            table_id:,
            key:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/indexes/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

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
                response_type: Models::ColumnIndex
            )
        end

        # Delete an index.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the TablesDB service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] key Index Key.
        #
        # @return []
        def delete_index(
            database_id:,
            table_id:,
            key:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/indexes/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{key}', @client.encode_path(key))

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

        # Get a list of all the user&#039;s rows in a given table. You can use the query
        # params to filter your results.
        #
        # Rows returned by aggregate, groupBy or distinct queries hold only the
        # columns they select, group or aggregate, typed as a row types them, with a
        # joined column named by its join alias (`alias.column`). The response omits
        # their `$id`, `$sequence`, `$createdAt`, `$updatedAt`, `$permissions`,
        # `$databaseId` and `$tableId` unless they select or group it, and those of a
        # right or full join row that no row of this table matched. SDK row models
        # fill omitted system columns with empty values.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the TablesDB service [server integration](https://appwrite.io/docs/products/databases/tables#create-table).
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long.
        # @param [String] transaction_id Transaction ID to read uncommitted changes within the transaction.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        # @param [Integer] ttl TTL (seconds) for caching list responses. Responses are stored in an in-memory key-value cache, keyed per project, table, schema version (columns and indexes), caller authorization roles, and the exact query — so users with different permissions never share cached entries. Schema changes invalidate cached entries automatically; row writes do not, so choose a TTL you are comfortable serving as stale data. Set to 0 to disable caching. Lists with join queries are not cached. Must be between 0 and 86400 (24 hours).
        #
        # @return [RowList]
        def list_rows(
            database_id:,
            table_id:,
            queries: nil,
            transaction_id: nil,
            total: nil,
            ttl: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/rows'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                queries: queries,
                transactionId: transaction_id,
                total: total,
                ttl: ttl,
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
                response_type: Models::RowList
            )
        end

        # Create a new Row. Before using this route, you should create a new table
        # resource using either a [server
        # integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
        # API or directly from your database console.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable). Make sure to define columns before creating rows.
        # @param [String] row_id Row ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [Hash] data Row data as JSON object.
        # @param [Array] permissions An array of permissions strings. By default, only the current user is granted all permissions. [Learn more about permissions](https://appwrite.io/docs/permissions).
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [Row]
        def create_row(
            database_id:,
            table_id:,
            row_id:,
            data:,
            permissions: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if row_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "rowId"')
            end

            if data.nil?
                raise Appwrite::Exception.new('Missing required parameter: "data"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/rows'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                rowId: row_id,
                data: data,
                permissions: permissions,
                transactionId: transaction_id,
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
                response_type: Models::Row
            )
        end

        # Create new Rows. Before using this route, you should create a new table
        # resource using either a [server
        # integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
        # API or directly from your database console.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable). Make sure to define columns before creating rows.
        # @param [Array] rows Array of rows data as JSON objects.
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [RowList]
        def create_rows(
            database_id:,
            table_id:,
            rows:,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if rows.nil?
                raise Appwrite::Exception.new('Missing required parameter: "rows"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/rows'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                rows: rows,
                transactionId: transaction_id,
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
                response_type: Models::RowList
            )
        end

        # Create or update Rows. Before using this route, you should create a new
        # table resource using either a [server
        # integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
        # API or directly from your database console.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [Array] rows Array of row data as JSON objects. May contain partial rows.
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [RowList]
        def upsert_rows(
            database_id:,
            table_id:,
            rows:,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if rows.nil?
                raise Appwrite::Exception.new('Missing required parameter: "rows"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/rows'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                rows: rows,
                transactionId: transaction_id,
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
                response_type: Models::RowList
            )
        end

        # Update all rows that match your queries, if no queries are submitted then
        # all rows are updated. You can pass only specific fields to be updated.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [Hash] data Row data as JSON object. Include only column and value pairs to be updated.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long.
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [RowList]
        def update_rows(
            database_id:,
            table_id:,
            data: nil,
            queries: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/rows'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                data: data,
                queries: queries,
                transactionId: transaction_id,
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
                response_type: Models::RowList
            )
        end

        # Bulk delete rows using queries, if no queries are passed then all rows are
        # deleted.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long.
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [RowList]
        def delete_rows(
            database_id:,
            table_id:,
            queries: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/rows'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                queries: queries,
                transactionId: transaction_id,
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
                response_type: Models::RowList
            )
        end

        # Get a list of all the user&#039;s rows in a given table using a POST request.
        # This behaves identically to the list rows endpoint but accepts the queries
        # in the request body, allowing much larger `queries` arrays than can fit in
        # a URL query string.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the TablesDB service [server integration](https://appwrite.io/docs/products/databases/tables#create-table).
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed.
        # @param [String] transaction_id Transaction ID to read uncommitted changes within the transaction.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        # @param [Integer] ttl TTL (seconds) for caching list responses. Responses are stored in an in-memory key-value cache, keyed per project, table, schema version (columns and indexes), caller authorization roles, and the exact query — so users with different permissions never share cached entries. Schema changes invalidate cached entries automatically; row writes do not, so choose a TTL you are comfortable serving as stale data. Set to 0 to disable caching. Lists with join queries are not cached. Must be between 0 and 86400 (24 hours).
        #
        # @return [RowList]
        def create_query(
            database_id:,
            table_id:,
            queries: nil,
            transaction_id: nil,
            total: nil,
            ttl: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/rows/query'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))

            api_params = {
                queries: queries,
                transactionId: transaction_id,
                total: total,
                ttl: ttl,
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
                response_type: Models::RowList
            )
        end

        # Get a row by its unique ID. This endpoint response returns a JSON object
        # with the row data.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] row_id Row ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long.
        # @param [String] transaction_id Transaction ID to read uncommitted changes within the transaction.
        #
        # @return [Row]
        def get_row(
            database_id:,
            table_id:,
            row_id:,
            queries: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if row_id.nil? || row_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "rowId"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{rowId}', @client.encode_path(row_id))

            api_params = {
                queries: queries,
                transactionId: transaction_id,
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
                response_type: Models::Row
            )
        end

        # Create or update a Row. Before using this route, you should create a new
        # table resource using either a [server
        # integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
        # API or directly from your database console.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] row_id Row ID.
        # @param [Hash] data Row data as JSON object. Include all required columns of the row to be created or updated.
        # @param [Array] permissions An array of permissions strings. By default, the current permissions are inherited. [Learn more about permissions](https://appwrite.io/docs/permissions).
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [Row]
        def upsert_row(
            database_id:,
            table_id:,
            row_id:,
            data: nil,
            permissions: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if row_id.nil? || row_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "rowId"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{rowId}', @client.encode_path(row_id))

            api_params = {
                data: data,
                permissions: permissions,
                transactionId: transaction_id,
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
                response_type: Models::Row
            )
        end

        # Update a row by its unique ID. Using the patch method you can pass only
        # specific fields that will get updated.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] row_id Row ID.
        # @param [Hash] data Row data as JSON object. Include only columns and value pairs to be updated.
        # @param [Array] permissions An array of permissions strings. By default, the current permissions are inherited. [Learn more about permissions](https://appwrite.io/docs/permissions).
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [Row]
        def update_row(
            database_id:,
            table_id:,
            row_id:,
            data: nil,
            permissions: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if row_id.nil? || row_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "rowId"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{rowId}', @client.encode_path(row_id))

            api_params = {
                data: data,
                permissions: permissions,
                transactionId: transaction_id,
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
                response_type: Models::Row
            )
        end

        # Delete a row by its unique ID.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable).
        # @param [String] row_id Row ID.
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return []
        def delete_row(
            database_id:,
            table_id:,
            row_id:,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if row_id.nil? || row_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "rowId"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{rowId}', @client.encode_path(row_id))

            api_params = {
                transactionId: transaction_id,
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

        # Decrement a specific column of a row by a given value.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] row_id Row ID.
        # @param [String] column Column key.
        # @param [Float] value Value to increment the column by. The value must be a number.
        # @param [Float] min Minimum value for the column. If the current value is lesser than this value, an exception will be thrown.
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [Row]
        def decrement_row_column(
            database_id:,
            table_id:,
            row_id:,
            column:,
            value: nil,
            min: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if row_id.nil? || row_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "rowId"')
            end

            if column.nil? || column == ''
                raise Appwrite::Exception.new('Missing required parameter: "column"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}/{column}/decrement'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{rowId}', @client.encode_path(row_id))
                .gsub('{column}', @client.encode_path(column))

            api_params = {
                value: value,
                min: min,
                transactionId: transaction_id,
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
                response_type: Models::Row
            )
        end

        # Increment a specific column of a row by a given value.
        #
        # @param [String] database_id Database ID.
        # @param [String] table_id Table ID.
        # @param [String] row_id Row ID.
        # @param [String] column Column key.
        # @param [Float] value Value to increment the column by. The value must be a number.
        # @param [Float] max Maximum value for the column. If the current value is greater than this value, an error will be thrown.
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [Row]
        def increment_row_column(
            database_id:,
            table_id:,
            row_id:,
            column:,
            value: nil,
            max: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if table_id.nil? || table_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "tableId"')
            end

            if row_id.nil? || row_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "rowId"')
            end

            if column.nil? || column == ''
                raise Appwrite::Exception.new('Missing required parameter: "column"')
            end

            api_path = '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}/{column}/increment'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{tableId}', @client.encode_path(table_id))
                .gsub('{rowId}', @client.encode_path(row_id))
                .gsub('{column}', @client.encode_path(column))

            api_params = {
                value: value,
                max: max,
                transactionId: transaction_id,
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
                response_type: Models::Row
            )
        end
    end
end
