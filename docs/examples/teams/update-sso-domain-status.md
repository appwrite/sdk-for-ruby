```ruby
require 'appwrite'

include Appwrite

client = Client.new
    .set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    .set_project('<YOUR_PROJECT_ID>') # Your project ID
    .set_key('<YOUR_API_KEY>') # Your secret API key

teams = Teams.new(client)

result = teams.update_sso_domain_status(
    team_id: '<TEAM_ID>',
    domain_id: '<DOMAIN_ID>'
)
```
