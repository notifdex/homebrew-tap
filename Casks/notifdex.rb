cask "notifdex" do
  version "0.3.1"
  sha256 "8e9261160ca3f8e14cc5eac7510c4dd9612d53b6db8e208e731643f67246625e"

  url "https://github.com/notifdex/notifdex/releases/download/v#{version}/Notifdex-#{version}-macOS-universal.zip"
  name "Notifdex"
  desc "Local macOS notification inbox and people notebook"
  homepage "https://notifdex.com/"

  depends_on macos: :sonoma

  app "Notifdex.app"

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
