# frozen_string_literal: true

module Appwrite
    class Databases < Service
        def initialize(client)
            @client = client
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.list` instead.
        #
        # Get a list of all databases from the current Appwrite project. You can use
        # the search parameter to filter your results.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: name
        # @param [String] search Search term to filter your list results. Max length: 256 chars.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [DatabaseList]
        def list(
            queries: nil,
            search: nil,
            total: nil
        )
            api_path = '/databases'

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

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.create` instead.
        #
        # Create a new Database.
        #
        #
        # @param [String] database_id Unique Id. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] name Database name. Max length: 128 chars.
        # @param [] enabled Is the database enabled? When set to &#039;disabled&#039;, users cannot access the database but Server SDKs with an API key can still read and write to the database. No data is lost when this is toggled.
        # @param [String] description Optional description for the database.
        #
        # @return [Database]
        def create(
            database_id:,
            name:,
            enabled: nil,
            description: nil
        )
            if database_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            api_path = '/databases'

            api_params = {
                databaseId: database_id,
                name: name,
                enabled: enabled,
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
                response_type: Models::Database
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.listTransactions` instead.
        #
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
            api_path = '/databases/transactions'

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

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createTransaction` instead.
        #
        # Create a new transaction.
        #
        # @param [Integer] ttl Seconds before the transaction expires.
        #
        # @return [Transaction]
        def create_transaction(
            ttl: nil
        )
            api_path = '/databases/transactions'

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

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.getTransaction` instead.
        #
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

            api_path = '/databases/transactions/{transactionId}'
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

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateTransaction` instead.
        #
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

            api_path = '/databases/transactions/{transactionId}'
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

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.deleteTransaction` instead.
        #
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

            api_path = '/databases/transactions/{transactionId}'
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

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createOperations` instead.
        #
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

            api_path = '/databases/transactions/{transactionId}/operations'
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

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.get` instead.
        #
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

            api_path = '/databases/{databaseId}'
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

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.update` instead.
        #
        # Update a database by its unique ID.
        #
        # @param [String] database_id Database ID.
        # @param [String] name Database name. Max length: 128 chars.
        # @param [] enabled Is database enabled? When set to &#039;disabled&#039;, users cannot access the database but Server SDKs with an API key can still read and write to the database. No data is lost when this is toggled. By default, the current setting is kept.
        # @param [String] description Optional description for the database.
        #
        # @return [Database]
        def update(
            database_id:,
            name: nil,
            enabled: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            api_path = '/databases/{databaseId}'
                .gsub('{databaseId}', @client.encode_path(database_id))

            api_params = {
                name: name,
                enabled: enabled,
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
                response_type: Models::Database
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.delete` instead.
        #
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

            api_path = '/databases/{databaseId}'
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

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.listTables` instead.
        #
        # Get a list of all collections that belong to the provided databaseId. You
        # can use the search parameter to filter your results.
        #
        # @param [String] database_id Database ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: name, enabled, documentSecurity
        # @param [String] search Search term to filter your list results. Max length: 256 chars.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [CollectionList]
        def list_collections(
            database_id:,
            queries: nil,
            search: nil,
            total: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            api_path = '/databases/{databaseId}/collections'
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
                response_type: Models::CollectionList
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createTable` instead.
        #
        # Create a new Collection. Before using this route, you should create a new
        # database resource using either a [server
        # integration](https://appwrite.io/docs/server/databases#databasesCreateCollection)
        # API or directly from your database console.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Unique Id. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] name Collection name. Max length: 128 chars.
        # @param [Array] permissions An array of permissions strings. By default, no user is granted with any permissions. [Learn more about permissions](https://appwrite.io/docs/permissions).
        # @param [] document_security Enables configuring permissions for individual documents. A user needs one of document or collection level permissions to access a document. [Learn more about permissions](https://appwrite.io/docs/permissions).
        # @param [] enabled Is collection enabled? When set to &#039;disabled&#039;, users cannot access the collection but Server SDKs with and API key can still read and write to the collection. No data is lost when this is toggled.
        # @param [Array] attributes Array of attribute definitions to create. Each attribute should contain: key (string), type (string: string, varchar, text, mediumtext, longtext, integer, bigint, double, boolean, datetime, point, linestring, polygon, email, url, ip, enum), size (integer, required for string and varchar types), required (boolean, optional), default (mixed, optional), array (boolean, optional), and type-specific options.
        # @param [Array] indexes Array of index definitions to create. Each index should contain: key (string), type (string: key, fulltext, unique, spatial, trigram), attributes (array of attribute keys), orders (array of ASC/DESC, optional), and lengths (array of integers, optional).
        # @param [String] description Optional description for the collection.
        #
        # @return [Collection]
        def create_collection(
            database_id:,
            collection_id:,
            name:,
            permissions: nil,
            document_security: nil,
            enabled: nil,
            attributes: nil,
            indexes: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if name.nil?
                raise Appwrite::Exception.new('Missing required parameter: "name"')
            end

            api_path = '/databases/{databaseId}/collections'
                .gsub('{databaseId}', @client.encode_path(database_id))

            api_params = {
                collectionId: collection_id,
                name: name,
                permissions: permissions,
                documentSecurity: document_security,
                enabled: enabled,
                attributes: attributes,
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
                response_type: Models::Collection
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.getTable` instead.
        #
        # Get a collection by its unique ID. This endpoint response returns a JSON
        # object with the collection metadata.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        #
        # @return [Collection]
        def get_collection(
            database_id:,
            collection_id:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::Collection
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateTable` instead.
        #
        # Update a collection by its unique ID.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] name Collection name. Max length: 128 chars.
        # @param [Array] permissions An array of permission strings. By default, the current permissions are inherited. [Learn more about permissions](https://appwrite.io/docs/permissions).
        # @param [] document_security Enables configuring permissions for individual documents. A user needs one of document or collection level permissions to access a document. [Learn more about permissions](https://appwrite.io/docs/permissions).
        # @param [] enabled Is collection enabled? When set to &#039;disabled&#039;, users cannot access the collection but Server SDKs with and API key can still read and write to the collection. No data is lost when this is toggled.
        # @param [] purge When true, purge all cached list responses for this collection as part of the update. Use this to force readers to see fresh data immediately instead of waiting for the cache TTL to expire.
        # @param [String] description Optional description for the collection.
        #
        # @return [Collection]
        def update_collection(
            database_id:,
            collection_id:,
            name: nil,
            permissions: nil,
            document_security: nil,
            enabled: nil,
            purge: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

            api_params = {
                name: name,
                permissions: permissions,
                documentSecurity: document_security,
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
                response_type: Models::Collection
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.deleteTable` instead.
        #
        # Delete a collection by its unique ID. Only users with write permissions
        # have access to delete this resource.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        #
        # @return []
        def delete_collection(
            database_id:,
            collection_id:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.listColumns` instead.
        #
        # List attributes in the collection.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: key, type, size, required, array, status, error
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [AttributeList]
        def list_attributes(
            database_id:,
            collection_id:,
            queries: nil,
            total: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeList
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createBigIntColumn` instead.
        #
        # Create a bigint attribute. Optionally, minimum and maximum values can be
        # provided.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [Integer] min Minimum value
        # @param [Integer] max Maximum value
        # @param [Integer] default Default value. Cannot be set when attribute is required.
        # @param [] array Is attribute an array?
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeBigint]
        def create_big_int_attribute(
            database_id:,
            collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/bigint'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeBigint
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateBigIntColumn` instead.
        #
        # Update a bigint attribute. Changing the `default` value will not update
        # already existing documents.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [Integer] default Default value. Cannot be set when attribute is required.
        # @param [Integer] min Minimum value
        # @param [Integer] max Maximum value
        # @param [String] new_key New Attribute Key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeBigint]
        def update_big_int_attribute(
            database_id:,
            collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/bigint/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeBigint
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createBooleanColumn` instead.
        #
        # Create a boolean attribute.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [] array Is attribute an array?
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeBoolean]
        def create_boolean_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default: nil,
            array: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/boolean'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeBoolean
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateBooleanColumn` instead.
        #
        # Update a boolean attribute. Changing the `default` value will not update
        # already existing documents.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#createCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [String] new_key New attribute key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeBoolean]
        def update_boolean_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/boolean/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeBoolean
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createDatetimeColumn` instead.
        #
        # Create a date time attribute according to the ISO 8601 standard.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#createCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value for the attribute in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format. Cannot be set when attribute is required.
        # @param [] array Is attribute an array?
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeDatetime]
        def create_datetime_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default: nil,
            array: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/datetime'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeDatetime
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateDatetimeColumn` instead.
        #
        # Update a date time attribute. Changing the `default` value will not update
        # already existing documents.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [String] new_key New attribute key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeDatetime]
        def update_datetime_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/datetime/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeDatetime
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createEmailColumn` instead.
        #
        # Create an email attribute.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [] array Is attribute an array?
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeEmail]
        def create_email_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default: nil,
            array: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/email'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeEmail
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateEmailColumn` instead.
        #
        # Update an email attribute. Changing the `default` value will not update
        # already existing documents.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [String] new_key New Attribute Key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeEmail]
        def update_email_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/email/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeEmail
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createEnumColumn` instead.
        #
        # Create an enum attribute. The `elements` param acts as a white-list of
        # accepted values for this attribute.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [Array] elements Array of enum values.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [] array Is attribute an array?
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeEnum]
        def create_enum_attribute(
            database_id:,
            collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/enum'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeEnum
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateEnumColumn` instead.
        #
        # Update an enum attribute. Changing the `default` value will not update
        # already existing documents.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [Array] elements Updated list of enum values.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [String] new_key New Attribute Key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeEnum]
        def update_enum_attribute(
            database_id:,
            collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/enum/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeEnum
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createFloatColumn` instead.
        #
        # Create a float attribute. Optionally, minimum and maximum values can be
        # provided.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [Float] min Minimum value.
        # @param [Float] max Maximum value.
        # @param [Float] default Default value. Cannot be set when required.
        # @param [] array Is attribute an array?
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeFloat]
        def create_float_attribute(
            database_id:,
            collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/float'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeFloat
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateFloatColumn` instead.
        #
        # Update a float attribute. Changing the `default` value will not update
        # already existing documents.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [Float] default Default value. Cannot be set when required.
        # @param [Float] min Minimum value.
        # @param [Float] max Maximum value.
        # @param [String] new_key New Attribute Key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeFloat]
        def update_float_attribute(
            database_id:,
            collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/float/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeFloat
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createIntegerColumn` instead.
        #
        # Create an integer attribute. Optionally, minimum and maximum values can be
        # provided.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [Integer] min Minimum value
        # @param [Integer] max Maximum value
        # @param [Integer] default Default value. Cannot be set when attribute is required.
        # @param [] array Is attribute an array?
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeInteger]
        def create_integer_attribute(
            database_id:,
            collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/integer'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeInteger
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateIntegerColumn` instead.
        #
        # Update an integer attribute. Changing the `default` value will not update
        # already existing documents.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [Integer] default Default value. Cannot be set when attribute is required.
        # @param [Integer] min Minimum value
        # @param [Integer] max Maximum value
        # @param [String] new_key New Attribute Key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeInteger]
        def update_integer_attribute(
            database_id:,
            collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/integer/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeInteger
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createIpColumn` instead.
        #
        # Create IP address attribute.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value. Cannot be set when attribute is required.
        # @param [] array Is attribute an array?
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeIp]
        def create_ip_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default: nil,
            array: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/ip'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeIp
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateIpColumn` instead.
        #
        # Update an ip attribute. Changing the `default` value will not update
        # already existing documents.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value. Cannot be set when attribute is required.
        # @param [String] new_key New Attribute Key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeIp]
        def update_ip_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/ip/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeIp
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createLineColumn` instead.
        #
        # Create a geometric line attribute.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [Array] default Default value for attribute when not provided, two-dimensional array of coordinate pairs, [[longitude, latitude], [longitude, latitude], …], listing the vertices of the line in order. Cannot be set when attribute is required.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeLine]
        def create_line_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/line'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeLine
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateLineColumn` instead.
        #
        # Update a line attribute. Changing the `default` value will not update
        # already existing documents.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#createCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [Array] default Default value for attribute when not provided, two-dimensional array of coordinate pairs, [[longitude, latitude], [longitude, latitude], …], listing the vertices of the line in order. Cannot be set when attribute is required.
        # @param [String] new_key New attribute key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeLine]
        def update_line_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default: nil,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/line/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeLine
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createLongtextColumn` instead.
        #
        # Create a longtext attribute.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [] array Is attribute an array?
        # @param [] encrypt Toggle encryption for the attribute. Encryption enhances security by not storing any plain text values in the database. However, encrypted attributes cannot be queried.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeLongtext]
        def create_longtext_attribute(
            database_id:,
            collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/longtext'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeLongtext
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateLongtextColumn` instead.
        #
        # Update a longtext attribute. Changing the `default` value will not update
        # already existing documents.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [String] new_key New Attribute Key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeLongtext]
        def update_longtext_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/longtext/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeLongtext
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createMediumtextColumn` instead.
        #
        # Create a mediumtext attribute.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [] array Is attribute an array?
        # @param [] encrypt Toggle encryption for the attribute. Encryption enhances security by not storing any plain text values in the database. However, encrypted attributes cannot be queried.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeMediumtext]
        def create_mediumtext_attribute(
            database_id:,
            collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/mediumtext'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeMediumtext
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateMediumtextColumn` instead.
        #
        # Update a mediumtext attribute. Changing the `default` value will not update
        # already existing documents.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [String] new_key New Attribute Key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeMediumtext]
        def update_mediumtext_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/mediumtext/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeMediumtext
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createPointColumn` instead.
        #
        # Create a geometric point attribute.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [Array] default Default value for attribute when not provided, array of two numbers [longitude, latitude], representing a single coordinate. Cannot be set when attribute is required.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributePoint]
        def create_point_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/point'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributePoint
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updatePointColumn` instead.
        #
        # Update a point attribute. Changing the `default` value will not update
        # already existing documents.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#createCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [Array] default Default value for attribute when not provided, array of two numbers [longitude, latitude], representing a single coordinate. Cannot be set when attribute is required.
        # @param [String] new_key New attribute key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributePoint]
        def update_point_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default: nil,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/point/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributePoint
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createPolygonColumn` instead.
        #
        # Create a geometric polygon attribute.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [Array] default Default value for attribute when not provided, three-dimensional array where the outer array holds one or more linear rings, [[[longitude, latitude], …], …], the first ring is the exterior boundary, any additional rings are interior holes, and each ring must start and end with the same coordinate pair. Cannot be set when attribute is required.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributePolygon]
        def create_polygon_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/polygon'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributePolygon
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updatePolygonColumn` instead.
        #
        # Update a polygon attribute. Changing the `default` value will not update
        # already existing documents.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#createCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [Array] default Default value for attribute when not provided, three-dimensional array where the outer array holds one or more linear rings, [[[longitude, latitude], …], …], the first ring is the exterior boundary, any additional rings are interior holes, and each ring must start and end with the same coordinate pair. Cannot be set when attribute is required.
        # @param [String] new_key New attribute key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributePolygon]
        def update_polygon_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default: nil,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/polygon/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributePolygon
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createRelationshipColumn` instead.
        #
        # Create relationship attribute. [Learn more about relationship
        # attributes](https://appwrite.io/docs/databases-relationships#relationship-attributes).
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] related_collection_id Related Collection ID.
        # @param [RelationshipType] type Relationship type. Possible values are: oneToOne, oneToMany, manyToOne, manyToMany.
        # @param [] two_way Is Two Way?
        # @param [String] key Attribute Key.
        # @param [String] two_way_key Two Way Attribute Key.
        # @param [RelationMutate] on_delete Delete constraint. Possible values are: cascade, restrict, setNull.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeRelationship]
        def create_relationship_attribute(
            database_id:,
            collection_id:,
            related_collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if related_collection_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "relatedCollectionId"')
            end

            if type.nil?
                raise Appwrite::Exception.new('Missing required parameter: "type"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/relationship'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

            api_params = {
                relatedCollectionId: related_collection_id,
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
                response_type: Models::AttributeRelationship
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateRelationshipColumn` instead.
        #
        # Update relationship attribute. [Learn more about relationship
        # attributes](https://appwrite.io/docs/databases-relationships#relationship-attributes).
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [RelationMutate] on_delete Delete constraint. Possible values are: cascade, restrict, setNull.
        # @param [String] new_key New Attribute Key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeRelationship]
        def update_relationship_attribute(
            database_id:,
            collection_id:,
            key:,
            on_delete: nil,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/relationship/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeRelationship
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createStringColumn` instead.
        #
        # Create a string attribute.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Attribute Key.
        # @param [Integer] size Attribute size for text attributes, in number of characters.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [] array Is attribute an array?
        # @param [] encrypt Toggle encryption for the attribute. Encryption enhances security by not storing any plain text values in the database. However, encrypted attributes cannot be queried.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeString]
        def create_string_attribute(
            database_id:,
            collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/string'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeString
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateStringColumn` instead.
        #
        # Update a string attribute. Changing the `default` value will not update
        # already existing documents.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new table using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [Integer] size Maximum size of the string attribute.
        # @param [String] new_key New Attribute Key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeString]
        def update_string_attribute(
            database_id:,
            collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/string/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeString
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createTextColumn` instead.
        #
        # Create a text attribute.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [] array Is attribute an array?
        # @param [] encrypt Toggle encryption for the attribute. Encryption enhances security by not storing any plain text values in the database. However, encrypted attributes cannot be queried.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeText]
        def create_text_attribute(
            database_id:,
            collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/text'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeText
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateTextColumn` instead.
        #
        # Update a text attribute. Changing the `default` value will not update
        # already existing documents.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [String] new_key New Attribute Key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeText]
        def update_text_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/text/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeText
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createUrlColumn` instead.
        #
        # Create a URL attribute.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [] array Is attribute an array?
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeUrl]
        def create_url_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default: nil,
            array: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if required.nil?
                raise Appwrite::Exception.new('Missing required parameter: "required"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/url'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeUrl
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateUrlColumn` instead.
        #
        # Update an url attribute. Changing the `default` value will not update
        # already existing documents.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [String] new_key New Attribute Key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeUrl]
        def update_url_attribute(
            database_id:,
            collection_id:,
            key:,
            required:,
            default:,
            new_key: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/url/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeUrl
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createVarcharColumn` instead.
        #
        # Create a varchar attribute.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Attribute Key.
        # @param [Integer] size Attribute size for varchar attributes, in number of characters. Maximum size is 16381.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [] array Is attribute an array?
        # @param [] encrypt Toggle encryption for the attribute. Encryption enhances security by not storing any plain text values in the database. However, encrypted attributes cannot be queried.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeVarchar]
        def create_varchar_attribute(
            database_id:,
            collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/varchar'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::AttributeVarchar
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateVarcharColumn` instead.
        #
        # Update a varchar attribute. Changing the `default` value will not update
        # already existing documents.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Attribute Key.
        # @param [] required Is attribute required?
        # @param [String] default Default value for attribute when not provided. Cannot be set when attribute is required.
        # @param [Integer] size Maximum size of the varchar attribute.
        # @param [String] new_key New Attribute Key.
        # @param [String] description Optional description for the attribute.
        #
        # @return [AttributeVarchar]
        def update_varchar_attribute(
            database_id:,
            collection_id:,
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

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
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

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/varchar/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::AttributeVarchar
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.getColumn` instead.
        #
        # Get attribute by ID.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        #
        # @return [AttributeBoolean, AttributeBigint, AttributeInteger, AttributeFloat, AttributeEmail, AttributeEnum, AttributeUrl, AttributeIp, AttributeDatetime, AttributeRelationship, AttributePoint, AttributeLine, AttributePolygon, AttributeVarchar, AttributeText, AttributeMediumtext, AttributeLongtext, AttributeString]
        def get_attribute(
            database_id:,
            collection_id:,
            key:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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

                return Models::AttributeEmail.from(map: response)
            end

            if response['type'] == 'string' && response['format'] == 'enum'

                return Models::AttributeEnum.from(map: response)
            end

            if response['type'] == 'string' && response['format'] == 'url'

                return Models::AttributeUrl.from(map: response)
            end

            if response['type'] == 'string' && response['format'] == 'ip'

                return Models::AttributeIp.from(map: response)
            end

            if response['type'] == 'boolean'

                return Models::AttributeBoolean.from(map: response)
            end

            if response['type'] == 'bigint'

                return Models::AttributeBigint.from(map: response)
            end

            if response['type'] == 'integer'

                return Models::AttributeInteger.from(map: response)
            end

            if response['type'] == 'double'

                return Models::AttributeFloat.from(map: response)
            end

            if response['type'] == 'datetime'

                return Models::AttributeDatetime.from(map: response)
            end

            if response['type'] == 'relationship'

                return Models::AttributeRelationship.from(map: response)
            end

            if response['type'] == 'point'

                return Models::AttributePoint.from(map: response)
            end

            if response['type'] == 'linestring'

                return Models::AttributeLine.from(map: response)
            end

            if response['type'] == 'polygon'

                return Models::AttributePolygon.from(map: response)
            end

            if response['type'] == 'varchar'

                return Models::AttributeVarchar.from(map: response)
            end

            if response['type'] == 'text'

                return Models::AttributeText.from(map: response)
            end

            if response['type'] == 'mediumtext'

                return Models::AttributeMediumtext.from(map: response)
            end

            if response['type'] == 'longtext'

                return Models::AttributeLongtext.from(map: response)
            end

            if response['type'] == 'string'

                return Models::AttributeString.from(map: response)
            end

            raise Exception, "Unable to match response to any expected response model"
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.deleteColumn` instead.
        #
        # Deletes an attribute.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] key Attribute Key.
        #
        # @return []
        def delete_attribute(
            database_id:,
            collection_id:,
            key:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/attributes/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.listRows` instead.
        #
        # Get a list of all the user&#039;s documents in a given collection. You can use
        # the query params to filter your results.
        #
        # Documents returned by aggregate, groupBy or distinct queries hold only the
        # attributes they select, group or aggregate, typed as a document types them,
        # with a joined attribute named by its join alias (`alias.attribute`). The
        # response omits their `$id`, `$sequence`, `$createdAt`, `$updatedAt`,
        # `$permissions`, `$databaseId` and `$collectionId` unless they select or
        # group it, and those of a right or full join document that no document of
        # this collection matched. SDK document models fill omitted system attributes
        # with empty values.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long.
        # @param [String] transaction_id Transaction ID to read uncommitted changes within the transaction.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        # @param [Integer] ttl TTL (seconds) for caching list responses. Responses are stored in an in-memory key-value cache, keyed per project, collection, schema version (attributes and indexes), caller authorization roles, and the exact query — so users with different permissions never share cached entries. Schema changes invalidate cached entries automatically; document writes do not, so choose a TTL you are comfortable serving as stale data. Set to 0 to disable caching. Lists with join queries are not cached. Must be between 0 and 86400 (24 hours).
        #
        # @return [DocumentList]
        def list_documents(
            database_id:,
            collection_id:,
            queries: nil,
            transaction_id: nil,
            total: nil,
            ttl: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/documents'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::DocumentList
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createRow` instead.
        #
        # Create a new Document. Before using this route, you should create a new
        # collection resource using either a [server
        # integration](https://appwrite.io/docs/server/databases#databasesCreateCollection)
        # API or directly from your database console.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection). Make sure to define attributes before creating documents.
        # @param [String] document_id Document ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [Hash] data Document data as JSON object.
        # @param [Array] permissions An array of permissions strings. By default, only the current user is granted all permissions. [Learn more about permissions](https://appwrite.io/docs/permissions).
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [Document]
        def create_document(
            database_id:,
            collection_id:,
            document_id:,
            data:,
            permissions: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if document_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "documentId"')
            end

            if data.nil?
                raise Appwrite::Exception.new('Missing required parameter: "data"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/documents'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

            api_params = {
                documentId: document_id,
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
                response_type: Models::Document
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createRows` instead.
        #
        # Create new Documents. Before using this route, you should create a new
        # collection resource using either a [server
        # integration](https://appwrite.io/docs/server/databases#databasesCreateCollection)
        # API or directly from your database console.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection). Make sure to define attributes before creating documents.
        # @param [Array] documents Array of documents data as JSON objects.
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [DocumentList]
        def create_documents(
            database_id:,
            collection_id:,
            documents:,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if documents.nil?
                raise Appwrite::Exception.new('Missing required parameter: "documents"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/documents'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

            api_params = {
                documents: documents,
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
                response_type: Models::DocumentList
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.upsertRows` instead.
        #
        # Create or update Documents. Before using this route, you should create a
        # new collection resource using either a [server
        # integration](https://appwrite.io/docs/server/databases#databasesCreateCollection)
        # API or directly from your database console.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [Array] documents Array of document data as JSON objects. May contain partial documents.
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [DocumentList]
        def upsert_documents(
            database_id:,
            collection_id:,
            documents:,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if documents.nil?
                raise Appwrite::Exception.new('Missing required parameter: "documents"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/documents'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

            api_params = {
                documents: documents,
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
                response_type: Models::DocumentList
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateRows` instead.
        #
        # Update all documents that match your queries, if no queries are submitted
        # then all documents are updated. You can pass only specific fields to be
        # updated.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [Hash] data Document data as JSON object. Include only attribute and value pairs to be updated.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long.
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [DocumentList]
        def update_documents(
            database_id:,
            collection_id:,
            data: nil,
            queries: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/documents'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::DocumentList
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.deleteRows` instead.
        #
        # Bulk delete documents using queries, if no queries are passed then all
        # documents are deleted.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long.
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [DocumentList]
        def delete_documents(
            database_id:,
            collection_id:,
            queries: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/documents'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::DocumentList
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createQuery` instead.
        #
        # Get a list of all the user&#039;s documents in a given collection using a POST
        # request. This behaves identically to the list documents endpoint but
        # accepts the queries in the request body, allowing much larger `queries`
        # arrays than can fit in a URL query string.
        #
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed.
        # @param [String] transaction_id Transaction ID to read uncommitted changes within the transaction.
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        # @param [Integer] ttl TTL (seconds) for caching list responses. Responses are stored in an in-memory key-value cache, keyed per project, collection, schema version (attributes and indexes), caller authorization roles, and the exact query — so users with different permissions never share cached entries. Schema changes invalidate cached entries automatically; document writes do not, so choose a TTL you are comfortable serving as stale data. Set to 0 to disable caching. Lists with join queries are not cached. Must be between 0 and 86400 (24 hours).
        #
        # @return [DocumentList]
        def create_query(
            database_id:,
            collection_id:,
            queries: nil,
            transaction_id: nil,
            total: nil,
            ttl: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/documents/query'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::DocumentList
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.getRow` instead.
        #
        # Get a document by its unique ID. This endpoint response returns a JSON
        # object with the document data.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] document_id Document ID.
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long.
        # @param [String] transaction_id Transaction ID to read uncommitted changes within the transaction.
        #
        # @return [Document]
        def get_document(
            database_id:,
            collection_id:,
            document_id:,
            queries: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if document_id.nil? || document_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "documentId"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/documents/{documentId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
                .gsub('{documentId}', @client.encode_path(document_id))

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
                response_type: Models::Document
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.upsertRow` instead.
        #
        # Create or update a Document. Before using this route, you should create a
        # new collection resource using either a [server
        # integration](https://appwrite.io/docs/server/databases#databasesCreateCollection)
        # API or directly from your database console.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] document_id Document ID.
        # @param [Hash] data Document data as JSON object. Include all required attributes of the document to be created or updated.
        # @param [Array] permissions An array of permissions strings. By default, the current permissions are inherited. [Learn more about permissions](https://appwrite.io/docs/permissions).
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [Document]
        def upsert_document(
            database_id:,
            collection_id:,
            document_id:,
            data: nil,
            permissions: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if document_id.nil? || document_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "documentId"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/documents/{documentId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
                .gsub('{documentId}', @client.encode_path(document_id))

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
                response_type: Models::Document
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.updateRow` instead.
        #
        # Update a document by its unique ID. Using the patch method you can pass
        # only specific fields that will get updated.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] document_id Document ID.
        # @param [Hash] data Document data as JSON object. Include only attribute and value pairs to be updated.
        # @param [Array] permissions An array of permissions strings. By default, the current permissions are inherited. [Learn more about permissions](https://appwrite.io/docs/permissions).
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [Document]
        def update_document(
            database_id:,
            collection_id:,
            document_id:,
            data: nil,
            permissions: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if document_id.nil? || document_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "documentId"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/documents/{documentId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
                .gsub('{documentId}', @client.encode_path(document_id))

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
                response_type: Models::Document
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.deleteRow` instead.
        #
        # Delete a document by its unique ID.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] document_id Document ID.
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return []
        def delete_document(
            database_id:,
            collection_id:,
            document_id:,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if document_id.nil? || document_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "documentId"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/documents/{documentId}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
                .gsub('{documentId}', @client.encode_path(document_id))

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

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.decrementRowColumn` instead.
        #
        # Decrement a specific attribute of a document by a given value.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] document_id Document ID.
        # @param [String] attribute Attribute key.
        # @param [Float] value Value to increment the attribute by. The value must be a number.
        # @param [Float] min Minimum value for the attribute. If the current value is lesser than this value, an exception will be thrown.
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [Document]
        def decrement_document_attribute(
            database_id:,
            collection_id:,
            document_id:,
            attribute:,
            value: nil,
            min: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if document_id.nil? || document_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "documentId"')
            end

            if attribute.nil? || attribute == ''
                raise Appwrite::Exception.new('Missing required parameter: "attribute"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/documents/{documentId}/{attribute}/decrement'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
                .gsub('{documentId}', @client.encode_path(document_id))
                .gsub('{attribute}', @client.encode_path(attribute))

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
                response_type: Models::Document
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.incrementRowColumn` instead.
        #
        # Increment a specific attribute of a document by a given value.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID.
        # @param [String] document_id Document ID.
        # @param [String] attribute Attribute key.
        # @param [Float] value Value to increment the attribute by. The value must be a number.
        # @param [Float] max Maximum value for the attribute. If the current value is greater than this value, an error will be thrown.
        # @param [String] transaction_id Transaction ID for staging the operation.
        #
        # @return [Document]
        def increment_document_attribute(
            database_id:,
            collection_id:,
            document_id:,
            attribute:,
            value: nil,
            max: nil,
            transaction_id: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if document_id.nil? || document_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "documentId"')
            end

            if attribute.nil? || attribute == ''
                raise Appwrite::Exception.new('Missing required parameter: "attribute"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/documents/{documentId}/{attribute}/increment'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
                .gsub('{documentId}', @client.encode_path(document_id))
                .gsub('{attribute}', @client.encode_path(attribute))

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
                response_type: Models::Document
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.listIndexes` instead.
        #
        # List indexes in the collection.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: key, type, status, attributes, error
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [IndexList]
        def list_indexes(
            database_id:,
            collection_id:,
            queries: nil,
            total: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/indexes'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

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
                response_type: Models::IndexList
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.createIndex` instead.
        #
        # Creates an index on the attributes listed. Your index should include all
        # the attributes you will query in a single request.
        # Type can be `key`, `fulltext`, `unique`, `spatial`, or `trigram`. `trigram`
        # is only available on PostgreSQL and lets `contains`, `startsWith`, and
        # `endsWith` queries on string attributes use an index.
        # Relationship attributes can be indexed only on the side that stores the
        # related ID on this collection: either side of a one-to-one, the parent side
        # of a many-to-one, or the child side of a one-to-many. Many-to-many
        # relationships, the parent side of a one-to-many, and the child side of a
        # many-to-one store nothing on this collection and cannot be indexed.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Index Key.
        # @param [DatabasesIndexType] type Index type.
        # @param [Array] attributes Array of attributes to index. Maximum of 100 attributes are allowed, each 32 characters long.
        # @param [Array] orders Array of index orders. Maximum of 100 orders are allowed.
        # @param [Array] lengths Length of index. Maximum of 100
        # @param [String] description Optional description for the index.
        #
        # @return [Index]
        def create_index(
            database_id:,
            collection_id:,
            key:,
            type:,
            attributes:,
            orders: nil,
            lengths: nil,
            description: nil
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil?
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            if type.nil?
                raise Appwrite::Exception.new('Missing required parameter: "type"')
            end

            if attributes.nil?
                raise Appwrite::Exception.new('Missing required parameter: "attributes"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/indexes'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))

            api_params = {
                key: key,
                type: type,
                attributes: attributes,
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
                response_type: Models::Index
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.getIndex` instead.
        #
        # Get an index by its unique ID.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Index Key.
        #
        # @return [Index]
        def get_index(
            database_id:,
            collection_id:,
            key:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/indexes/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
                response_type: Models::Index
            )
        end

        #
        # @deprecated This API has been deprecated since 1.8.0. Please use `TablesDB.deleteIndex` instead.
        #
        # Delete an index.
        #
        # @param [String] database_id Database ID.
        # @param [String] collection_id Collection ID. You can create a new collection using the Database service [server integration](https://appwrite.io/docs/server/databases#databasesCreateCollection).
        # @param [String] key Index Key.
        #
        # @return []
        def delete_index(
            database_id:,
            collection_id:,
            key:
        )
            if database_id.nil? || database_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "databaseId"')
            end

            if collection_id.nil? || collection_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "collectionId"')
            end

            if key.nil? || key == ''
                raise Appwrite::Exception.new('Missing required parameter: "key"')
            end

            api_path = '/databases/{databaseId}/collections/{collectionId}/indexes/{key}'
                .gsub('{databaseId}', @client.encode_path(database_id))
                .gsub('{collectionId}', @client.encode_path(collection_id))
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
    end
end
