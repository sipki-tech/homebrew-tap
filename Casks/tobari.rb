cask "tobari" do
  version "0.2.1"
  sha256 "59b246357993eaf29ff1e02183cb37c09b42652a76c75d9b967688ca2434c19f"

  url "https://tobari.sipki.tech/download/Tobari-#{version}-arm64.dmg"
  name "Tobari"
  desc "Desktop environment where CLI AI agents live in persistent Spaces"
  homepage "https://tobari.sipki.tech/"

  livecheck do
    url "https://tobari.sipki.tech/releases/macos/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Tobari.app"
  binary "#{appdir}/Tobari.app/Contents/MacOS/tobarid", target: "tobari"

  uninstall launchctl: "tech.sipki.tobari.daemon",
            quit:      "tech.sipki.tobari"

  zap trash: [
    "~/.tobari",
    "~/Library/Logs/tech.sipki.tobari",
    "~/Library/Saved Application State/tech.sipki.tobari.savedState",
    "~/Library/WebKit/tech.sipki.tobari",
  ]
end
