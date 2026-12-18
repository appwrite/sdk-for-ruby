# frozen_string_literal: true

module Appwrite
    module Models
        class SandboxExecution
            attr_reader :exit_code
            attr_reader :stdout
            attr_reader :stderr
            attr_reader :truncated
            attr_reader :duration

            def initialize(
                exit_code:,
                stdout:,
                stderr:,
                truncated:,
                duration:
            )
                @exit_code = exit_code
                @stdout = stdout
                @stderr = stderr
                @truncated = truncated
                @duration = duration
            end

            def self.from(map:)
                map = { "exitCode" => 0, "stdout" => "", "stderr" => "", "truncated" => false, "duration" => 0 }.merge(map)
                SandboxExecution.new(
                    exit_code: map["exitCode"],
                    stdout: map["stdout"],
                    stderr: map["stderr"],
                    truncated: map["truncated"],
                    duration: map["duration"]
                )
            end

            def to_map
                {
                    "exitCode": @exit_code,
                    "stdout": @stdout,
                    "stderr": @stderr,
                    "truncated": @truncated,
                    "duration": @duration
                }
            end
        end
    end
end
