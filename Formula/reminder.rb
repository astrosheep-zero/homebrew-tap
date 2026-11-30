class Reminder < Formula
  desc "Native Apple Reminders CLI and MCP server"
  homepage "https://github.com/astrosheep-zero/reminders-cli"
  url "https://github.com/astrosheep-zero/reminders-cli/releases/download/v0.5.1/reminders-cli-v0.5.1.tar.gz"
  version "0.5.1"
  sha256 "04b22a509c72bd80553c0849d4437b1d53f011426c86df79cfcaf71d20ed7e48"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    libexec.install "RemindersBridge.app"
    bin.write_exec_script libexec/"RemindersBridge.app/Contents/MacOS/reminder"
  end

  def caveats
    <<~EOS
      Run `reminder setup` yourself to request Reminders full access.
      MCP clients should run `#{opt_bin}/reminder mcp`.
      This prebuilt bundle uses ad-hoc signing (not notarized); macOS may require Privacy & Security approval, and upgrades may require running `reminder setup` again.
      Private ReminderKit APIs require macOS 26+ and may change between OS releases.
    EOS
  end

  test do
    version_out = JSON.parse(shell_output("#{bin}/reminder --version --json"))
    assert_equal "ok", version_out.fetch("status")
    assert_equal version.to_s, version_out.fetch("result").fetch("version")

    help_out = JSON.parse(shell_output("#{bin}/reminder add --help --json"))
    assert_equal "ok", help_out.fetch("status")
    assert_equal "add", help_out.fetch("result").fetch("tool")
    assert_equal "object", help_out.fetch("result").fetch("inputSchema").fetch("type")

    system "/usr/bin/codesign", "--verify", "--strict", libexec/"RemindersBridge.app"
  end
end
