cask "ren" do
  version "0.1.0"
  sha256 "967c649241f86c663bd79f0cc8c84ed3606bf5b59689dbd7cd0a4d4ab4acff52"

  url "https://github.com/renhq-dev/ren/releases/download/v#{version}/ren_#{version}_aarch64.dmg"
  name "ren"
  desc "Workspace for AI coding agents"
  homepage "https://renhq.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "ren.app"

  zap trash: [
    "~/Library/Application Support/dev.renhq.ren",
    "~/Library/Caches/dev.renhq.ren",
    "~/Library/HTTPStorages/dev.renhq.ren",
    "~/Library/Preferences/dev.renhq.ren.plist",
    "~/Library/Saved Application State/dev.renhq.ren.savedState",
    "~/Library/WebKit/dev.renhq.ren",
  ]

  caveats <<~EOS
    ren.app connects to ren's server on this Mac. With Node 22.16 or later, install and start it with:
      npm install --global renhq
      ren service install
  EOS
end
