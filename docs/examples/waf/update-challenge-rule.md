```ruby
require 'appwrite'

include Appwrite

client = Client.new
    .set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    .set_project('<YOUR_PROJECT_ID>') # Your project ID
    .set_key('<YOUR_API_KEY>') # Your secret API key

waf = Waf.new(client)

result = waf.update_challenge_rule(
    rule_id: '<RULE_ID>',
    resource_type: 'api', # optional
    resource_id: '<RESOURCE_ID>', # optional
    name: '<NAME>', # optional
    description: '<DESCRIPTION>', # optional
    challenge_type: 'compute', # optional
    priority: -100000, # optional
    enabled: false, # optional
    conditions: [], # optional
    difficulty: 1, # optional
    ttl: 900, # optional
    password: 'password', # optional
    attempts: 1, # optional
    attempts_interval: 60, # optional
    schedule: {} # optional
)
```
