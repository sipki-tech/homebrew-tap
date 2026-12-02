cask "tobari" do
  version "0.1.0"
  sha256 "c8914bbd6c03769fd5b46acbf178067277a3929afe2d3a5ca9a5950db21789a2"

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
  depends_on macos: ">= :sequoia"

  app "Tobari.app"
  binary "#{appdir}/Tobari.app/Contents/MacOS/tobarid", target: "tobari"

  uninstall quit:      "tech.sipki.tobari",
            launchctl: "tech.sipki.tobari.daemon"

  zap trash: [
    "~/.tobari",
    "~/Library/Logs/tech.sipki.tobari",
    "~/Library/Saved Application State/tech.sipki.tobari.savedState",
    "~/Library/WebKit/tech.sipki.tobari",
  ]
end
