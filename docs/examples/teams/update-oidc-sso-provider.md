```ruby
require 'appwrite'

include Appwrite

client = Client.new
    .set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    .set_project('<YOUR_PROJECT_ID>') # Your project ID
    .set_key('<YOUR_API_KEY>') # Your secret API key

teams = Teams.new(client)

result = teams.update_oidc_sso_provider(
    team_id: '<TEAM_ID>',
    provider_id: '<PROVIDER_ID>',
    name: '<NAME>',
    roles: [],
    client_id: '<CLIENT_ID>',
    client_secret: '<CLIENT_SECRET>', # optional
    well_known_url: nil, # optional
    authorization_url: nil, # optional
    token_url: nil, # optional
    user_info_url: nil, # optional
    enabled: false # optional
)
```
