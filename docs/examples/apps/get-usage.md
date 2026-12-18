```ruby
require 'appwrite'

include Appwrite
include Appwrite::Enums

client = Client.new
    .set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    .set_project('<YOUR_PROJECT_ID>') # Your project ID
    .set_session('') # The user session to authenticate with

apps = Apps.new(client)

result = apps.get_usage(
    app_id: '<APP_ID>',
    range: UsageRange::TWENTY_FOUR_HOURS # optional
)
```
