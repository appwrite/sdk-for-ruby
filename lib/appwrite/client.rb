# frozen_string_literal: true

require 'net/http'
require 'uri'
require 'json'
require 'cgi/escape'

module Appwrite
    class Client
        def initialize
            @chunk_size = 5 * 1024 * 1024
            @headers = {
                'user-agent' => RUBY_PLATFORM + ':ruby-' + RUBY_VERSION,
                'x-sdk-name' => 'Ruby',
                'x-sdk-platform' => 'server',
                'x-sdk-language' => 'ruby',
                'x-sdk-version' => '32.0.0',
                'X-Appwrite-Response-Format' => '2.8.1'
            }
            @endpoint = 'https://cloud.appwrite.io/v1'
            @config = {}
        end

        # Set Project
        #
        # Your project ID
        #
        # @param [String] value The value to set for the Project header
        #
        # @return [self]
        def set_project(value)
            @config['project'] = value

            self
        end

        # Set Key
        #
        # Your secret API key
        #
        # @param [String] value The value to set for the Key header
        #
        # @return [self]
        def set_key(value)
            add_header('x-appwrite-key', value)
            @config['key'] = value

            self
        end

        # Set Organization
        #
        # Your organization ID
        #
        # @param [String] value The value to set for the Organization header
        #
        # @return [self]
        def set_organization(value)
            add_header('x-appwrite-organization', value)
            @config['organization'] = value

            self
        end

        # Set JWT
        #
        # Your secret JSON Web Token
        #
        # @param [String] value The value to set for the JWT header
        #
        # @return [self]
        def set_jwt(value)
            add_header('x-appwrite-jwt', value)
            @config['jwt'] = value

            self
        end

        # Set Bearer
        #
        # The OAuth access token to authenticate with
        #
        # @param [String] value The value to set for the Bearer header
        #
        # @return [self]
        def set_bearer(value)
            add_header('authorization', "Bearer #{value}")
            @config['bearer'] = value

            self
        end

        # Set Locale
        #
        # @param [String] value The value to set for the Locale header
        #
        # @return [self]
        def set_locale(value)
            add_header('x-appwrite-locale', value)
            @config['locale'] = value

            self
        end

        # Set Environment
        #
        # The ID of the project environment to act in, alongside the project ID. Used with Appwrite Cloud projects that have environments.
        #
        # @param [String] value The value to set for the Environment header
        #
        # @return [self]
        def set_environment(value)
            add_header('x-appwrite-environment', value)
            @config['environment'] = value

            self
        end

        # Set Session
        #
        # The user session to authenticate with
        #
        # @param [String] value The value to set for the Session header
        #
        # @return [self]
        def set_session(value)
            add_header('x-appwrite-session', value)
            @config['session'] = value

            self
        end

        # Set ForwardedUserAgent
        #
        # The user agent string of the client that made the request
        #
        # @param [String] value The value to set for the ForwardedUserAgent header
        #
        # @return [self]
        def set_forwarded_user_agent(value)
            add_header('x-forwarded-user-agent', value)
            @config['forwardeduseragent'] = value

            self
        end

        # Set ForwardedIP
        #
        # The IP address of the client that made the request
        #
        # @param [String] value The value to set for the ForwardedIP header
        #
        # @return [self]
        def set_forwarded_ip(value)
            add_header('x-forwarded-ip', value)
            @config['forwardedip'] = value

            self
        end

        # Set Cookie
        #
        # The user cookie to authenticate with. Used by SDKs that forward an incoming Cookie header in server-side runtimes.
        #
        # @param [String] value The value to set for the Cookie header
        #
        # @return [self]
        def set_cookie(value)
            add_header('cookie', value)
            @config['cookie'] = value

            self
        end

        # Set ImpersonateUserId
        #
        # Impersonate a user by ID
        #
        # @param [String] value The value to set for the ImpersonateUserId header
        #
        # @return [self]
        def set_impersonate_user_id(value)
            add_header('x-appwrite-impersonate-user-id', value)
            @config['impersonateuserid'] = value

            self
        end

        # Set ImpersonateUserEmail
        #
        # Impersonate a user by email
        #
        # @param [String] value The value to set for the ImpersonateUserEmail header
        #
        # @return [self]
        def set_impersonate_user_email(value)
            add_header('x-appwrite-impersonate-user-email', value)
            @config['impersonateuseremail'] = value

            self
        end

        # Set ImpersonateUserPhone
        #
        # Impersonate a user by phone
        #
        # @param [String] value The value to set for the ImpersonateUserPhone header
        #
        # @return [self]
        def set_impersonate_user_phone(value)
            add_header('x-appwrite-impersonate-user-phone', value)
            @config['impersonateuserphone'] = value

            self
        end

        def get_config(key)
            @config[key] || ''
        end

        # Set endpoint.
        #
        # @param [String] endpoint The endpoint to set
        #
        # @return [self]
        def set_endpoint(endpoint)
            if not endpoint.start_with?('http://') and not endpoint.start_with?('https://')
                raise Appwrite::Exception.new('Invalid endpoint URL: ' + endpoint)
            end

            @endpoint = endpoint

            self
        end

        # Set self signed.
        #
        # @param [String] self_signed Whether to allow self signed certificates.
        #
        # @return [self]
        def set_self_signed(self_signed = true)
            @self_signed = self_signed

            self
        end

        # Add Header
        #
        # @param [String] key The key for the header to add
        # @param [String] value The value for the header to add
        #
        # @return [self]
        def add_header(key, value)
            @headers[key.downcase] = value

            self
        end

        # Get request headers
        #
        # @return [Hash]
        def get_headers
            @headers.dup
        end

        # Encode a value as one path segment.
        #
        # Every byte but letters, digits and -_.!~*'() is escaped, as
        # encodeURIComponent does, so a value fills exactly the segment it replaces.
        #
        # @param [String] value The path parameter value
        #
        # @return [String]
        def encode_path(value)
            segment = value.to_s
            raise Appwrite::Exception.new('Path parameter cannot be "." or ".."') if ['.', '..'].include?(segment)

            segment.b.gsub(/[^A-Za-z0-9\-_.!~*'()]/n) { |byte| format('%%%02X', byte.ord) }
        end

        # Send the HTTP request.
        #
        # @param [String] method The HTTP method for the request
        # @param [String] path The path for the request
        # @param [Hash] headers The headers to send with the request
        # @param [Hash] params The parameters to send with the request
        # @param [Class] response_type The type of response to return
        #
        # @return [self]
        def call(
            method:,
            path: '',
            headers: {},
            params: {},
            response_type: nil
        )
            params = params.transform_values { |value| Query._flatten(value) }

            separator = path.include?('?') ? '&' : '?'
            uri = URI.parse(@endpoint + path + ((method == "GET" && params.length) ? separator + encode(params) : ''))

            fetch(method, uri, headers, params, response_type)
        end

        # Send the HTTP request to an endpoint that answers with server-sent events,
        # and yield each event as it arrives. Leaving the block closes the connection.
        # An enumerator sends the request each time it is read.
        #
        # @param [String] method The HTTP method for the request
        # @param [String] path The path for the request
        # @param [Hash] headers The headers to send with the request
        # @param [Hash] params The parameters to send with the request
        #
        # @yield [StreamEvent] Each event of the response
        #
        # @return [Enumerator] The events, when no block is given
        def stream(
            method:,
            path: '',
            headers: {},
            params: {}
        )
            unless block_given?
                return to_enum(:stream, method: method, path: path, headers: headers, params: params)
            end

            params = params.transform_values { |value| Query._flatten(value) }

            separator = path.include?('?') ? '&' : '?'
            uri = URI.parse(@endpoint + path + ((method == "GET" && params.length) ? separator + encode(params) : ''))

            http, payload, headers = prepare(method, uri, headers, params)
            # Net::HTTP sends a GET again when its connection is lost, which would start the stream over.
            http.max_retries = 0
            request = Net::HTTPGenericRequest.new(method, true, true, uri.request_uri, headers)
            yielding = false

            begin
                http.start do
                    http.request(request, payload) do |response|
                        # A quiet stream only carries a comment now and then, so no pause ends it.
                        http.read_timeout = nil

                        if response.is_a?(Net::HTTPRedirection)
                            raise Appwrite::Exception.new("Redirect to #{response['location']} not followed", response.code, nil, response.body)
                        end

                        raise stream_error(response.body.to_s, response.code) if response.code.to_i >= 400

                        read_events(response) do |event|
                            yielding = true
                            yield event
                            yielding = false
                        end
                    end
                end
            rescue Appwrite::Exception
                raise
            rescue => error
                # An error of the block is the caller's own, not a failed request.
                raise if yielding

                raise Appwrite::Exception.new(error.message)
            end

            nil
        end

        def chunked_upload(
            path:,
            headers:,
            params:,
            param_name: '',
            id_param_name: nil,
            on_progress: nil,
            response_type: nil,
            method: 'POST'
        )
            input_file = params[param_name.to_sym]

            if input_file.nil?
                return call(
                    method: method,
                    path: path,
                    headers: headers,
                    params: params,
                    response_type: response_type,
                )
            end

            case input_file.source_type
            when 'path'
                size = ::File.size(input_file.path)
            when 'string'
                size = input_file.data.bytesize
            end

            if size <= @chunk_size || response_type == "text"
                if input_file.source_type == 'path'
                    input_file.data = IO.read(input_file.path)
                end
                params[param_name.to_sym] = input_file
                return call(
                    method: method,
                    path: path,
                    headers: headers,
                    params: params,
                    response_type: response_type,
                )
            end

            offset = 0
            id_param_name = id_param_name.to_sym if id_param_name
            upload_id = nil
            chunks_uploaded = 0
            if id_param_name&.empty? == false
                upload_id = params[id_param_name]
            end
            if upload_id && !upload_id.empty?
                # Make a request to check if a file already exists
                begin
                    current = call(
                        method: "GET",
                        path: "#{path}/#{encode_path(upload_id)}",
                        headers: headers,
                        params: {}
                    )
                    chunks_uploaded = current['chunksUploaded'].to_i
                    offset = chunks_uploaded * @chunk_size
                rescue Appwrite::Exception => error
                    raise error unless error.code.to_i == 404
                end
            end

            total_chunks = (size.to_f / @chunk_size).ceil
            chunks = []
            while offset < size
                chunks << {
                    index: chunks_uploaded.to_i,
                    start: offset,
                    ending: [offset + @chunk_size, size].min
                }
                offset += @chunk_size
                chunks_uploaded = chunks_uploaded.to_i + 1
            end

            result = current if defined?(current)
            return result unless chunks.any?

            upload_chunk = lambda do |chunk, current_upload_id|
                case input_file.source_type
                when 'path'
                    string = IO.read(input_file.path, chunk[:ending] - chunk[:start], chunk[:start])
                when 'string'
                    string = input_file.data.byteslice(chunk[:start], chunk[:ending] - chunk[:start])
                end

                chunk_params = params.merge(param_name.to_sym => InputFile::from_string(
                    string,
                    filename: input_file.filename,
                    mime_type: input_file.mime_type
                ))

                chunk_headers = headers.merge('content-range' => "bytes #{chunk[:start]}-#{chunk[:ending] - 1}/#{size}")
                chunk_headers['x-appwrite-id'] = current_upload_id if current_upload_id

                call(
                    method: method,
                    path: path,
                    headers: chunk_headers,
                    params: chunk_params,
                )
            end

            result = upload_chunk.call(chunks.first, upload_id)
            upload_id = result['$id'] if result['$id']
            completed_count = chunks.first[:index] + 1
            uploaded_size = chunks.first[:ending]

            upload_complete = lambda do |chunk_result|
                chunks_uploaded = chunk_result['chunksUploaded']
                return false if chunks_uploaded.nil?

                chunks_total = chunk_result['chunksTotal'] || total_chunks
                chunks_uploaded.to_i >= chunks_total.to_i
            end

            progress = {
                id: result['$id'],
                progress: uploaded_size.to_f / size.to_f * 100.0,
                size_uploaded: uploaded_size,
                chunks_total: result['chunksTotal'] || total_chunks,
                chunks_uploaded: result['chunksUploaded'] || completed_count
            }
            on_progress.call(progress) unless on_progress.nil?

            mutex = Mutex.new
            queue = Queue.new
            chunks.drop(1).each { |chunk| queue << chunk }
            first_error = nil
            last_result = result
            completed_result = nil

            workers = [8, queue.size].min.times.map do
                Thread.new do
                    loop do
                        break if mutex.synchronize { !first_error.nil? }

                        chunk = begin
                            queue.pop(true)
                        rescue ThreadError
                            nil
                        end
                        break unless chunk

                        begin
                            chunk_result = upload_chunk.call(chunk, upload_id)
                        rescue => error
                            mutex.synchronize { first_error ||= error }
                            break
                        end
                        mutex.synchronize do
                            completed_count += 1
                            uploaded_size += chunk[:ending] - chunk[:start]
                            last_result = chunk_result
                            completed_result = chunk_result if upload_complete.call(chunk_result)
                            progress = {
                                id: upload_id,
                                progress: uploaded_size.to_f / size.to_f * 100.0,
                                size_uploaded: uploaded_size,
                                chunks_total: chunk_result['chunksTotal'] || total_chunks,
                                chunks_uploaded: chunk_result['chunksUploaded'] || completed_count
                            }
                            on_progress.call(progress) unless on_progress.nil?
                        end
                    end
                end
            end

            workers.each(&:join)
            raise first_error if first_error

            result = completed_result || last_result

            return result unless response_type.respond_to?("from")

            response_type.from(map: result)
        end

        private

        def fetch(
            method,
            uri,
            headers,
            params,
            response_type = nil
        )
            http, payload, headers = prepare(method, uri, headers, params)

            begin
                response = http.send_request(method, uri.request_uri, payload, headers)
            rescue => error
                raise Appwrite::Exception.new(error.message)
            end

            warnings = response['x-appwrite-warning']
            if warnings
                warnings.split(';').each do |warning|
                    warn "Warning: #{warning}"
                end
            end

            location = response['location']
            if response_type == "location"
                return location
            end

            # A redirect is reported, not followed: it would carry the API key to
            # wherever it points, possibly another host.
            if response.is_a?(Net::HTTPRedirection)
                raise Appwrite::Exception.new("Redirect to #{location} not followed", response.code, nil, response.body)
            end

            if response.content_type == 'application/json'
                begin
                    result = JSON.parse(response.body)
                rescue JSON::ParserError
                    raise Appwrite::Exception.new(response.body, response.code, nil, response.body)
                end

                if response.code.to_i >= 400
                    raise Appwrite::Exception.new(result['message'], response.code, result['type'], response.body)
                end

                unless response_type.respond_to?("from")
                    return result
                end

                return response_type.from(map: result)
            end

            if response.code.to_i >= 400
                raise Appwrite::Exception.new(response.body, response.code, response, response.body)
            end

            if response_type == "text"
                return decode_text(response)
            end

            if response.respond_to?("body_permitted?")
                return response.body if response.body_permitted?
            end

            return response
        end

        def prepare(method, uri, headers, params)
            http = Net::HTTP.new(uri.host, uri.port)
            http.use_ssl = uri.scheme == 'https'
            http.verify_mode = OpenSSL::SSL::VERIFY_NONE if @self_signed
            payload = ''

            headers = @headers.merge(headers)

            params.compact!

            if method != "GET"
                case headers[:'content-type']
                when 'application/json'
                    payload = params.to_json
                when 'multipart/form-data'
                    # A fixed boundary lets file content end its part and add fields.
                    boundary = "----#{SecureRandom.hex(16)}"
                    payload = encode_form_data(params, boundary) + "--#{boundary}--\r\n"
                    headers[:'content-type'] = "multipart/form-data; boundary=#{boundary}"
                else
                    payload = encode(params)
                end
            end

            [http, payload, headers]
        end

        def read_events(response)
            buffer = String.new
            name = ''
            data = []

            response.read_body do |chunk|
                buffer << chunk

                while (line = buffer.slice!(/\A[^\n]*\n/n))
                    line = line.chomp.force_encoding(Encoding::UTF_8).scrub

                    if line.empty?
                        # A blank line ends the event; one without data is skipped.
                        unless data.empty?
                            text = data.join("\n")
                            raise stream_error(text) if name == 'error'

                            yield StreamEvent.new(name.empty? ? 'message' : name, stream_data(text))
                        end
                        name = ''
                        data = []
                        next
                    end

                    # A line that starts with a colon is a comment, sent to keep the connection open.
                    next if line.start_with?(':')

                    field, value = line.split(':', 2)
                    value = (value || '').delete_prefix(' ')

                    case field
                    when 'event'
                        name = value
                    when 'data'
                        data << value
                    end
                end
            end
        end

        def stream_data(text)
            JSON.parse(text)
        rescue JSON::ParserError
            text
        end

        def stream_error(text, status = nil)
            data = stream_data(text)
            return Appwrite::Exception.new(text, status || 0, nil, text) unless data.is_a?(Hash)

            Appwrite::Exception.new(data['message'] || text, status || data['code'] || 0, data['type'], text)
        end

        def decode_text(response)
            charset = response.type_params['charset'] || 'utf-8'
            encoding = begin
                Encoding.find(charset)
            rescue ArgumentError
                Encoding::UTF_8
            end

            String.new(response.body.to_s, encoding: encoding).encode(Encoding::UTF_8)
        end

        def encode_form_data(value, boundary, key = nil)
            case value
            when Hash
                return encode_form_data(value.to_json, boundary, key) unless key.nil?

                value.map { |k, v| encode_form_data(v, boundary, k) }.join
            when Array
                value.map { |v| encode_form_data(v, boundary, "#{key}[]") }.join
            when nil
                ''
            else
                post_body = []
                if value.instance_of? InputFile
                    post_body << "--#{boundary}"
                    post_body << "Content-Disposition: form-data; name=\"#{escape_form_data_name(key)}\"; filename=\"#{escape_form_data_name(value.filename)}\""
                    post_body << "Content-Type: #{value.mime_type.to_s.delete("\r\n")}"
                    post_body << ""
                    post_body << value.data
                else
                    post_body << "--#{boundary}"
                    post_body << "Content-Disposition: form-data; name=\"#{escape_form_data_name(key)}\""
                    post_body << ""
                    post_body << value.to_s
                end
                post_body.join("\r\n") + "\r\n"
            end
        end

        # Field and file names are quoted in the part headers; escape what would
        # end the quoted string or the header line, as browsers do.
        def escape_form_data_name(name)
            name.to_s.gsub("\r", '%0D').gsub("\n", '%0A').gsub('"', '%22')
        end

        def encode(value, key = nil)
            case value
            when Hash  then value.map { |k, v| encode(v, append_key(key, k)) }.join('&')
            when Array then value.map { |v| encode(v, "#{key}[]") }.join('&')
            when nil   then ''
            else
                "#{key}=#{CGI.escape(value.to_s)}"
            end
        end

        def append_key(root_key, key)
            root_key.nil? ? key : "#{root_key}[#{key.to_s}]"
        end
    end
end
