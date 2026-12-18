```ruby
require 'appwrite'

include Appwrite

client = Client.new
    .set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    .set_project('<YOUR_PROJECT_ID>') # Your project ID
    .set_key('<YOUR_API_KEY>') # Your secret API key

sandboxes = Sandboxes.new(client)

result = sandboxes.get_process_output(
    sandbox_id: '<SANDBOX_ID>',
    process_id: '<PROCESS_ID>',
    offset: 0, # optional
    wait: 0 # optional
)
```
