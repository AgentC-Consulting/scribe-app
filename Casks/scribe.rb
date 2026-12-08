# frozen_string_literal: true

cask "scribe" do
  version "1.0.2"
  sha256 "8cc86d19d0e6d7d75770b43d369bf1183168eb48bbfd13899b60c811ac7908a9"

  url "https://github.com/AgentC-Consulting/scribe-app/releases/download/v#{version}/Scribe-Free-#{version}.dmg"
  name "Scribe"
  desc "Free, on-device dictation app"
  homepage "https://github.com/AgentC-Consulting/scribe-app"

  livecheck do
    url "https://github.com/AgentC-Consulting/scribe-app/releases"
    strategy :github_releases
    regex(/^v?(\d+\.\d+\.\d+(?:-beta\.\d+)?)$/i)
  end

  depends_on arch:  :arm64
  depends_on macos: :tahoe

  app "Scribe.app"

  zap trash: [
    "~/Library/Application Support/Scribe",
    "~/Library/Preferences/com.scribeapp.scribe.plist",
    "~/Library/Saved Application State/com.scribeapp.scribe.savedState",
  ]
end
