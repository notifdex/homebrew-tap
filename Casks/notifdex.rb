cask "notifdex" do
  version "0.5.8"
  sha256 "281486c8045d4996fef5680e8250688f5b649e9c08817c99a16b5759e7bf4630"

  url "https://github.com/notifdex/notifdex/releases/download/v#{version}/Notifdex-#{version}-macOS-universal.zip"
  name "Notifdex"
  desc "Local macOS notification inbox and people notebook"
  homepage "https://notifdex.com/"

  depends_on macos: :sonoma

  app "Notifdex.app"
  binary "#{appdir}/Notifdex.app/Contents/Helpers/notifdex"
  binary "#{appdir}/Notifdex.app/Contents/Helpers/notifdex-mcp"

  uninstall quit: "com.notifdex.mac"

  zap trash: [
    "~/Library/Application Support/Notifdex",
    "~/Library/Preferences/com.notifdex.mac.plist",
  ]

  caveats <<~EOS
    Open Notifdex from Applications or Spotlight to launch App Center (or use the
    menu bar icon anytime) and grant Accessibility access in:
    System Settings -> Privacy & Security -> Accessibility.

    Closing App Center keeps notification capture running in the background; click
    the Dock icon or press Cmd-Q to reopen or quit.

    For forwarded iPhone notifications, macOS 15 (Sequoia) and iOS 18 or later
    are required with iPhone Mirroring paired and "Allow notifications from iPhone"
    enabled in macOS System Settings.
  EOS
end
