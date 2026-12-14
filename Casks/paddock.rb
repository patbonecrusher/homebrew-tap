cask "paddock" do
  version "0.1.8"
  sha256 "4ff1cfe822bcc38e7782ff0506bc994727eb0b605c93b15227130a6eb7aa78c1"

  url "https://github.com/patbonecrusher/paddock/releases/download/v#{version}/Paddock-#{version}.zip"
  name "Paddock"
  desc "Terminal for agentic work showing every Claude Code subagent and worker"
  homepage "https://patbonecrusher.github.io/paddock/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Paddock.app"
  binary "#{appdir}/Paddock.app/Contents/MacOS/paddock"

  zap trash: [
    "~/.paddock",
    "~/Library/Caches/com.patlaplante.Paddock",
    "~/Library/Preferences/com.patlaplante.Paddock.plist",
    "~/Library/Saved Application State/com.patlaplante.Paddock.savedState",
    "~/Library/WebKit/com.patlaplante.Paddock",
  ]
end
