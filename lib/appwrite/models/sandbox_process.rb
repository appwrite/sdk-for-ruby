# frozen_string_literal: true

module Appwrite
    module Models
        class SandboxProcess
            attr_reader :id
            attr_reader :command
            attr_reader :pty
            attr_reader :running
            attr_reader :exit_code
            attr_reader :cols
            attr_reader :rows
            attr_reader :started_at
            attr_reader :ended_at

            def initialize(
                id:,
                command:,
                pty:,
                running:,
                exit_code: nil,
                cols:,
                rows:,
                started_at:,
                ended_at: nil
            )
                @id = id
                @command = command
                @pty = pty
                @running = running
                @exit_code = exit_code
                @cols = cols
                @rows = rows
                @started_at = started_at
                @ended_at = ended_at
            end

            def self.from(map:)
                map = { "$id" => "", "command" => "", "pty" => false, "running" => false, "cols" => 0, "rows" => 0, "startedAt" => "" }.merge(map)
                SandboxProcess.new(
                    id: map["$id"],
                    command: map["command"],
                    pty: map["pty"],
                    running: map["running"],
                    exit_code: map["exitCode"],
                    cols: map["cols"],
                    rows: map["rows"],
                    started_at: map["startedAt"],
                    ended_at: map["endedAt"]
                )
            end

            def to_map
                {
                    "$id": @id,
                    "command": @command,
                    "pty": @pty,
                    "running": @running,
                    "exitCode": @exit_code,
                    "cols": @cols,
                    "rows": @rows,
                    "startedAt": @started_at,
                    "endedAt": @ended_at
                }
            end
        end
    end
end
