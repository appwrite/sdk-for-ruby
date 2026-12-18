# frozen_string_literal: true

module Appwrite
    class Sandboxes < Service
        def initialize(client)
            @client = client
        end

        # List the sandboxes of the project. URLs are left out of the list; get a
        # sandbox to read its URL.
        #
        # @param [Array] queries Array of query strings generated using the Query class provided by the SDK. [Learn more about queries](https://appwrite.io/docs/queries). Maximum of 100 queries are allowed, each 4096 characters long. You may filter on the following attributes: image, specification, status
        # @param [] total When set to false, the total count returned will be 0 and will not be calculated.
        #
        # @return [SandboxList]
        def list(
            queries: nil,
            total: nil
        )
            api_path = '/sandboxes'

            api_params = {
                queries: queries,
                total: total,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::SandboxList
            )
        end

        # Create an isolated sandbox and wait until it is ready. Every sandbox runs
        # the same prepared image, with Node.js, Bun, Deno, Python, Go and Rust
        # installed through mise, and the Appwrite CLI, git, gh and common build
        # tools. Then run commands in it with create execution, manage its files, and
        # start background processes and terminals. Variables are set in the
        # environment of everything the sandbox runs. A sandbox is stopped after
        # `idleTimeout` seconds without traffic: its files, including packages
        # installed anywhere in it, are saved and the sandbox starts again on the
        # next call that uses it. Running processes do not survive a stop.
        #
        # @param [String] sandbox_id Sandbox ID. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        # @param [String] specification CPU and memory size of the sandbox. Your plan sets which sizes are available, as it does for functions.
        # @param [Integer] timeout Maximum duration of one request to the sandbox URL, in seconds. 0 means no limit. Defaults to 300.
        # @param [Integer] idle_timeout Seconds without traffic after which the sandbox is stopped. Your plan sets the maximum. Defaults to 900.
        # @param [Hash] variables Environment variables every command, process and terminal in the sandbox inherits, as an object of names to string values. Names use letters, digits and underscores, cannot start with a digit or `SANDBOX_`, and at most 100 are allowed. Variables are stored encrypted, to set again when the sandbox starts after a stop, and never returned.
        #
        # @return [Sandbox]
        def create(
            sandbox_id:,
            specification: nil,
            timeout: nil,
            idle_timeout: nil,
            variables: nil
        )
            if sandbox_id.nil?
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            api_path = '/sandboxes'

            api_params = {
                sandboxId: sandbox_id,
                specification: specification,
                timeout: timeout,
                idleTimeout: idle_timeout,
                variables: variables,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Sandbox
            )
        end

        # Get a sandbox by its unique ID, including its current status and URL. A
        # sandbox removed by its idle timeout is no longer found.
        #
        # @param [String] sandbox_id Sandbox ID.
        #
        # @return [Sandbox]
        def get(
            sandbox_id:
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            api_path = '/sandboxes/{sandboxId}'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Sandbox
            )
        end

        # Delete a sandbox, running or stopped. Its URL and the URLs of its exposed
        # ports stop working immediately, and its files are discarded: a stopped
        # sandbox&#039;s saved files can no longer be started from.
        #
        # @param [String] sandbox_id Sandbox ID.
        #
        # @return []
        def delete(
            sandbox_id:
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            api_path = '/sandboxes/{sandboxId}'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'DELETE',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # Run a shell command in a sandbox and wait for it to exit. The command runs
        # through `/bin/sh -c` in the workspace directory, with the sandbox&#039;s
        # variables. One execution runs at a time per sandbox; for commands that
        # should run alongside each other, keep running, or stream their output as it
        # is written, start a process instead.
        #
        # @param [String] sandbox_id Sandbox ID.
        # @param [String] command Shell command to run.
        # @param [Integer] timeout Seconds after which the command and everything it started are killed, with exit code 124. Defaults to 60, at most 300.
        #
        # @return [SandboxExecution]
        def create_execution(
            sandbox_id:,
            command:,
            timeout: nil
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            if command.nil?
                raise Appwrite::Exception.new('Missing required parameter: "command"')
            end

            api_path = '/sandboxes/{sandboxId}/executions'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))

            api_params = {
                command: command,
                timeout: timeout,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::SandboxExecution
            )
        end

        # List the files and directories in a directory of a sandbox&#039;s workspace.
        #
        # @param [String] sandbox_id Sandbox ID.
        # @param [String] xpath Directory path, relative to the workspace. Defaults to the workspace itself.
        #
        # @return [SandboxFileList]
        def list_files(
            sandbox_id:,
            xpath: nil
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            api_path = '/sandboxes/{sandboxId}/files'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))

            api_params = {
                path: xpath,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::SandboxFileList
            )
        end

        # Upload a file into a sandbox&#039;s workspace, creating its parent directories
        # and replacing a file already at the path. Files are limited to 5 MB; for
        # larger files, download them from inside the sandbox with an execution.
        #
        # @param [String] sandbox_id Sandbox ID.
        # @param [String] xpath File path, relative to the workspace.
        # @param [file] file Binary file, at most 5 MB. Appwrite SDKs provide helpers to handle file input. [Learn about file input](https://appwrite.io/docs/products/storage/upload-download#input-file).
        #
        # @return [SandboxFile]
        def create_file(
            sandbox_id:,
            xpath:,
            file:,
            on_progress: nil
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            if xpath.nil?
                raise Appwrite::Exception.new('Missing required parameter: "xpath"')
            end

            if file.nil?
                raise Appwrite::Exception.new('Missing required parameter: "file"')
            end

            api_path = '/sandboxes/{sandboxId}/files'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))

            api_params = {
                path: xpath,
                file: file,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'multipart/form-data',
                "accept": 'application/json',
            }

            id_param_name = nil
            param_name = 'file'

            @client.chunked_upload(
                path: api_path,
                headers: api_headers,
                params: api_params,
                param_name: param_name,
                id_param_name: id_param_name,
                on_progress: on_progress,
                method: 'POST',
                response_type: Models::SandboxFile
            )
        end

        # Delete a file from a sandbox&#039;s workspace. A directory is deleted with
        # everything in it.
        #
        # @param [String] sandbox_id Sandbox ID.
        # @param [String] xpath File or directory path, relative to the workspace. The workspace itself cannot be deleted.
        #
        # @return []
        def delete_file(
            sandbox_id:,
            xpath:
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            if xpath.nil?
                raise Appwrite::Exception.new('Missing required parameter: "xpath"')
            end

            api_path = '/sandboxes/{sandboxId}/files'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))

            api_params = {
                path: xpath,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'DELETE',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # Download a file from a sandbox&#039;s workspace. Files are limited to 50 MB; for
        # larger files, upload them from inside the sandbox with an execution.
        #
        # @param [String] sandbox_id Sandbox ID.
        # @param [String] xpath File path, relative to the workspace.
        #
        # @return []
        def get_file_download(
            sandbox_id:,
            xpath:
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            if xpath.nil?
                raise Appwrite::Exception.new('Missing required parameter: "xpath"')
            end

            api_path = '/sandboxes/{sandboxId}/files/download'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))

            api_params = {
                path: xpath,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": '*/*',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # Create a new sandbox from the files of an existing one, and wait until it
        # is ready. The fork starts with every file the source sandbox has at the
        # moment of the call, including packages installed anywhere in it, and runs
        # with the same size, timeouts and variables. From then on the two are
        # independent: changes in one never reach the other. A running source keeps
        # running: its files are saved first, which pauses new requests to it for a
        # moment. A stopped source is forked from the files it saved when it stopped.
        # Running processes are not copied, and the fork gets its own URL and preview
        # URLs.
        #
        # @param [String] sandbox_id ID of the sandbox to fork.
        # @param [String] fork_id ID of the new sandbox. Choose a custom ID or generate a random ID with `ID.unique()`. Valid chars are a-z, A-Z, 0-9, period, hyphen, and underscore. Can&#039;t start with a special char. Max length is 36 chars.
        #
        # @return [Sandbox]
        def create_fork(
            sandbox_id:,
            fork_id: nil
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            api_path = '/sandboxes/{sandboxId}/forks'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))

            api_params = {
                forkId: fork_id,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Sandbox
            )
        end

        # List a sandbox&#039;s ports: those something listens on, such as a dev server,
        # and those exposed to the internet, each exposed one with its public URL.
        # Nothing has to be declared: a server shows up as soon as it listens. A port
        # is reachable from the internet only once it is exposed. Like an execution,
        # this answers 409 while another execution runs.
        #
        # @param [String] sandbox_id Sandbox ID.
        #
        # @return [SandboxPortList]
        def list_ports(
            sandbox_id:
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            api_path = '/sandboxes/{sandboxId}/ports'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::SandboxPortList
            )
        end

        # Expose a port of a sandbox to the internet, such as a dev server&#039;s. The
        # port gets its own public URL, which anyone can open, and which reaches only
        # this port. A sandbox&#039;s ports are closed until exposed. Nothing has to
        # listen on the port yet, and the URL stays the same while the sandbox is
        # stopped and started again. Delete the port to close it.
        #
        # @param [String] sandbox_id Sandbox ID.
        # @param [Integer] port TCP port to expose.
        #
        # @return [SandboxPort]
        def create_port(
            sandbox_id:,
            port:
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            if port.nil?
                raise Appwrite::Exception.new('Missing required parameter: "port"')
            end

            api_path = '/sandboxes/{sandboxId}/ports'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))

            api_params = {
                port: port,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::SandboxPort
            )
        end

        # Close an exposed port of a sandbox. Its URL stops working within seconds
        # and is never handed out again: exposing the port again gives it a new URL.
        # Whatever listens on the port keeps running inside the sandbox.
        #
        # @param [String] sandbox_id Sandbox ID.
        # @param [Integer] port Exposed TCP port.
        #
        # @return []
        def delete_port(
            sandbox_id:,
            port:
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            if port.nil?
                raise Appwrite::Exception.new('Missing required parameter: "port"')
            end

            api_path = '/sandboxes/{sandboxId}/ports/{port}'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))
                .gsub('{port}', @client.encode_path(port))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'DELETE',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # List the processes of a sandbox, running and exited. A sandbox keeps up to
        # 32: the oldest exited ones are dropped to make room for new ones.
        #
        # @param [String] sandbox_id Sandbox ID.
        #
        # @return [SandboxProcessList]
        def list_processes(
            sandbox_id:
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            api_path = '/sandboxes/{sandboxId}/processes'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::SandboxProcessList
            )
        end

        # Start a process in a sandbox that runs in the background, alongside
        # executions and other processes: a dev server, a watcher, a long build. Read
        # what it writes with get process output, send it input, and delete it to
        # stop it.
        #
        # Set `pty` to run it on a terminal of `cols` by `rows`. Without a `command`,
        # a terminal runs an interactive shell: type into it with create process
        # input, draw its screen from get process output, and resize it with update
        # process size.
        #
        # @param [String] sandbox_id Sandbox ID.
        # @param [String] command Shell command to run. Required unless `pty` is set, where it defaults to an interactive shell.
        # @param [] pty Run the process on a terminal. Defaults to false.
        # @param [Integer] cols Terminal width in columns. Defaults to 80.
        # @param [Integer] rows Terminal height in rows. Defaults to 24.
        #
        # @return [SandboxProcess]
        def create_process(
            sandbox_id:,
            command: nil,
            pty: nil,
            cols: nil,
            rows: nil
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            api_path = '/sandboxes/{sandboxId}/processes'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))

            api_params = {
                command: command,
                pty: pty,
                cols: cols,
                rows: rows,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::SandboxProcess
            )
        end

        # Get a process of a sandbox, including whether it is still running and its
        # exit code once it has exited.
        #
        # @param [String] sandbox_id Sandbox ID.
        # @param [String] process_id Process ID.
        #
        # @return [SandboxProcess]
        def get_process(
            sandbox_id:,
            process_id:
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            if process_id.nil? || process_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "processId"')
            end

            api_path = '/sandboxes/{sandboxId}/processes/{processId}'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))
                .gsub('{processId}', @client.encode_path(process_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::SandboxProcess
            )
        end

        # Delete a process from a sandbox. A running process is killed first,
        # together with everything it started. Its output can no longer be read
        # afterwards.
        #
        # @param [String] sandbox_id Sandbox ID.
        # @param [String] process_id Process ID.
        #
        # @return []
        def delete_process(
            sandbox_id:,
            process_id:
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            if process_id.nil? || process_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "processId"')
            end

            api_path = '/sandboxes/{sandboxId}/processes/{processId}'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))
                .gsub('{processId}', @client.encode_path(process_id))

            api_params = {}

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'DELETE',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # Send input to a running process: written to its stdin, or typed into its
        # terminal, where control characters such as `\u0003` for Ctrl+C reach it as
        # keystrokes. Include the newline to submit a line.
        #
        # @param [String] sandbox_id Sandbox ID.
        # @param [String] process_id Process ID.
        # @param [String] data Input to send.
        #
        # @return []
        def create_process_input(
            sandbox_id:,
            process_id:,
            data:
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            if process_id.nil? || process_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "processId"')
            end

            if data.nil?
                raise Appwrite::Exception.new('Missing required parameter: "data"')
            end

            api_path = '/sandboxes/{sandboxId}/processes/{processId}/input'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))
                .gsub('{processId}', @client.encode_path(process_id))

            api_params = {
                data: data,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'POST',
                path: api_path,
                headers: api_headers,
                params: api_params,
            )
        end

        # Read what a process has written since `offset`, stdout and stderr together
        # in the order written. With `wait`, the request waits up to that many
        # seconds for output when there is none yet, so calling it in a loop from
        # `nextOffset` streams the output as it is written. Once `running` is false
        # and `data` is empty, everything has been read.
        #
        # @param [String] sandbox_id Sandbox ID.
        # @param [String] process_id Process ID.
        # @param [Integer] offset Byte offset to read from: 0, or the `nextOffset` of the previous read. Defaults to 0.
        # @param [Integer] wait Seconds to wait for output when there is none at `offset` yet. Defaults to 0, at most 30.
        #
        # @return [SandboxProcessOutput]
        def get_process_output(
            sandbox_id:,
            process_id:,
            offset: nil,
            wait: nil
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            if process_id.nil? || process_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "processId"')
            end

            api_path = '/sandboxes/{sandboxId}/processes/{processId}/output'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))
                .gsub('{processId}', @client.encode_path(process_id))

            api_params = {
                offset: offset,
                wait: wait,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "accept": 'application/json',
            }

            @client.call(
                method: 'GET',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::SandboxProcessOutput
            )
        end

        # Resize the terminal of a running process, for example when the window
        # showing it is resized. Programs running on it are told of the new size.
        #
        # @param [String] sandbox_id Sandbox ID.
        # @param [String] process_id Process ID.
        # @param [Integer] cols Terminal width in columns.
        # @param [Integer] rows Terminal height in rows.
        #
        # @return [SandboxProcess]
        def update_process_size(
            sandbox_id:,
            process_id:,
            cols:,
            rows:
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            if process_id.nil? || process_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "processId"')
            end

            if cols.nil?
                raise Appwrite::Exception.new('Missing required parameter: "cols"')
            end

            if rows.nil?
                raise Appwrite::Exception.new('Missing required parameter: "rows"')
            end

            api_path = '/sandboxes/{sandboxId}/processes/{processId}/size'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))
                .gsub('{processId}', @client.encode_path(process_id))

            api_params = {
                cols: cols,
                rows: rows,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::SandboxProcess
            )
        end

        # Stop or start a sandbox. Stopping saves every file in the sandbox,
        # including packages installed anywhere in it, then frees its compute. A stop
        # answers at once with the sandbox `stopping`, and it becomes `stopped` when
        # its files are saved; it cannot be started again until then. If the save
        # fails, the sandbox keeps running and returns to `ready`. A stopped sandbox
        # does not count toward your plan&#039;s running sandboxes. Starting brings it
        # back with its files, variables and preview URLs, at a new sandbox URL.
        # Running processes do not survive a stop. A stopped sandbox also starts by
        # itself on the next call that runs a command, starts a process or works on
        # its files. Calls on an existing process, and listing processes or ports,
        # never start it: a stopped sandbox has no processes and no listening ports.
        #
        # @param [String] sandbox_id Sandbox ID.
        # @param [String] status Status to move the sandbox to: `stopped` to stop it, `ready` to start it.
        #
        # @return [Sandbox]
        def update_status(
            sandbox_id:,
            status:
        )
            if sandbox_id.nil? || sandbox_id == ''
                raise Appwrite::Exception.new('Missing required parameter: "sandboxId"')
            end

            if status.nil?
                raise Appwrite::Exception.new('Missing required parameter: "status"')
            end

            api_path = '/sandboxes/{sandboxId}/status'
                .gsub('{sandboxId}', @client.encode_path(sandbox_id))

            api_params = {
                status: status,
            }

            api_headers = {
                "X-Appwrite-Project": @client.get_config('project'),
                "content-type": 'application/json',
                "accept": 'application/json',
            }

            @client.call(
                method: 'PATCH',
                path: api_path,
                headers: api_headers,
                params: api_params,
                response_type: Models::Sandbox
            )
        end
    end
end
