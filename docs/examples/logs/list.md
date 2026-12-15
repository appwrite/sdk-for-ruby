```ruby
require 'appwrite'

include Appwrite

client = Client.new
    .set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    .set_project('<YOUR_PROJECT_ID>') # Your project ID
    .set_key('<YOUR_API_KEY>') # Your secret API key

logs = Logs.new(client)

result = logs.list(
    resource_type: 'functions', # optional
    resource_id: '<RESOURCE_ID>', # optional
    queries: [], # optional
    total: false # optional
)
```
