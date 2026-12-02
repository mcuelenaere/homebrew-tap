cask "regi" do
  version "0.3.1"
  sha256 "3df791e46b5fd280139c2f2baa29b59c0c549abd27c1904f69540f8b055874db"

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
