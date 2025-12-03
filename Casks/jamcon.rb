cask "jamcon" do
  version "1.0.0"
  sha256 "REPLACE_WITH_ACTUAL_SHA256_FROM_RELEASE"

  url "https://github.com/jturnshek/JamCon/releases/download/v#{version}/JamCon-#{version}.dmg"
  name "JamCon"
  desc "Use Nintendo Joy-Con controllers as a wireless mouse and keyboard for macOS"
  homepage "https://github.com/jturnshek/JamCon"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "JamCon.app"

  postflight do
    system "open", "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"
  end

  zap trash: [
    "~/Library/Preferences/com.jamcon.app.plist",
  ]
end
