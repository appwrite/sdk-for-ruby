```ruby
require 'appwrite'

include Appwrite
include Appwrite::Enums

client = Client.new
    .set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    .set_project('<YOUR_PROJECT_ID>') # Your project ID
    .set_key('<YOUR_API_KEY>') # Your secret API key

analytics = Analytics.new(client)

result = analytics.update_goal(
    property_id: '<PROPERTY_ID>',
    goal_id: '<GOAL_ID>',
    name: '<NAME>', # optional
    type: AnalyticsGoalType::EVENT, # optional
    event_name: '<EVENT_NAME>', # optional
    page_path: '<PAGE_PATH>', # optional
    queries: [] # optional
)
```
