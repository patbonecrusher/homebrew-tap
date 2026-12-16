cask "paddock" do
  version "0.1.9"
  sha256 "130e5473db895692e53229229bde4c299c7707e7e0d6d3433012a011088bbd3e"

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
