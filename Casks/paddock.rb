cask "paddock" do
  version "0.1.7"
  sha256 "d8bcf71283eee1e242afa5e88fcab90d6bac46367c60de8f0025541b220a69f7"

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
