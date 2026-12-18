```ruby
require 'appwrite'

include Appwrite

client = Client.new
    .set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    .set_project('<YOUR_PROJECT_ID>') # Your project ID
    .set_key('<YOUR_API_KEY>') # Your secret API key

postgresql = Postgresql.new(client)

result = postgresql.update_pooler(
    database_id: '<DATABASE_ID>',
    mode: 'transaction', # optional
    max_connections: 10, # optional
    default_pool_size: 1, # optional
    read_write_splitting: false # optional
)
```
