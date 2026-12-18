```ruby
require 'appwrite'

include Appwrite

client = Client.new
    .set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    .set_project('<YOUR_PROJECT_ID>') # Your project ID
    .set_key('<YOUR_API_KEY>') # Your secret API key

sandboxes = Sandboxes.new(client)

result = sandboxes.create_process(
    sandbox_id: '<SANDBOX_ID>',
    command: '<COMMAND>', # optional
    pty: false, # optional
    cols: 1, # optional
    rows: 1 # optional
)
```
