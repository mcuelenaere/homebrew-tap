cask "regi" do
  version "0.4.0"
  sha256 "ec16d97695011ef2245f2f2c2a4120a02c38980ee463c7eb87eda5e68953a37a"

  url "https://github.com/mcuelenaere/regi/releases/download/v#{version}/Regi.dmg"
  name "Regi"
  desc "Client for JetKVM, PiKVM and VNC KVM-over-IP devices"
  homepage "https://github.com/mcuelenaere/regi"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Regi.app"

  # Keychain items (service "app.regi.mac.password") are not removed.
  zap trash: [
    "~/Library/Application Support/Regi",
    "~/Library/Caches/app.regi.mac",
    "~/Library/HTTPStorages/app.regi.mac",
    "~/Library/Preferences/app.regi.mac.plist",
    "~/Library/Saved Application State/app.regi.mac.savedState",
  ]
end
