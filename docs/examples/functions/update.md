```ruby
require 'appwrite'

include Appwrite
include Appwrite::Enums

client = Client.new
    .set_endpoint('https://<REGION>.cloud.appwrite.io/v1') # Your API Endpoint
    .set_project('<YOUR_PROJECT_ID>') # Your project ID
    .set_key('<YOUR_API_KEY>') # Your secret API key

functions = Functions.new(client)

result = functions.update(
    function_id: '<FUNCTION_ID>',
    name: '<NAME>',
    runtime: Runtime::NODE_14_5, # optional
    execute: ["any"], # optional
    events: [], # optional
    schedule: '0 0 * * *', # optional
    timeout: 1, # optional
    enabled: false, # optional
    logging: false, # optional
    entrypoint: '<ENTRYPOINT>', # optional
    commands: '<COMMANDS>', # optional
    scopes: [ProjectKeyScopes::PROJECT_READ], # optional
    installation_id: '<INSTALLATION_ID>', # optional
    provider_repository_id: '<PROVIDER_REPOSITORY_ID>', # optional
    provider_branch: '<PROVIDER_BRANCH>', # optional
    provider_silent_mode: false, # optional
    provider_root_directory: '<PROVIDER_ROOT_DIRECTORY>', # optional
    provider_branches: [], # optional
    provider_paths: [], # optional
    build_specification: 's-1vcpu-512mb', # optional
    runtime_specification: 's-1vcpu-512mb', # optional
    deployment_retention: 0, # optional
    interval: 0, # optional
    description: '<DESCRIPTION>', # optional
    provider_comments: false, # optional
    provider_deployments: false, # optional
    provider_statuses: false, # optional
    framework: nil, # optional
    email_enabled: false # optional
)
```
