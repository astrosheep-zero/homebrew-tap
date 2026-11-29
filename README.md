# astrosheep-zero Homebrew tap

## reminder

Native Apple Reminders CLI and local MCP server for agents. Requires Apple silicon and macOS 26+ (prebuilt arm64 bundle; no Swift toolchain, Xcode, or Command Line Tools needed).

```sh
brew install astrosheep-zero/tap/reminder
reminder --version
reminder --help
reminder add --help --json
reminder setup
```

For an MCP client, use `/opt/homebrew/bin/reminder` as the command and `["mcp"]` as its arguments.

The formula installs a prebuilt ad-hoc signed `Reminder.app` bundle in `libexec` and a `reminder` wrapper in `bin`. Installation does not launch the app, request permission, or modify keychains. macOS may prompt for Privacy & Security approval on first launch, and upgrades may require running `reminder setup` again. Only `setup` requests Reminders access.

Source, limitations and documentation: [astrosheep-zero/reminders-cli](https://github.com/astrosheep-zero/reminders-cli).
