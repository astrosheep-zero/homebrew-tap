class Reminder < Formula
  desc "Native Apple Reminders CLI and MCP server"
  homepage "https://github.com/astrosheep-zero/reminders-cli"
  url "https://github.com/astrosheep-zero/reminders-cli/releases/download/v0.5.2/reminders-cli-v0.5.2.tar.gz"
  version "0.5.2"
  sha256 "4f1e58aa4098a0b439a6e9f556eba1b262d2ecc99f819d9a2633ee8bea614e4b"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    libexec.install "RemindersBridge.app"
    bin.write_exec_script libexec/"RemindersBridge.app/Contents/MacOS/reminder"
  end

  def caveats
    <<~EOS
      The first Reminders command asks macOS for access; click Allow in the dialog.
      MCP clients should run `#{opt_bin}/reminder mcp`.
      This prebuilt bundle uses ad-hoc signing (not notarized); macOS may require Privacy & Security approval, and upgrades may ask for access again.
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
