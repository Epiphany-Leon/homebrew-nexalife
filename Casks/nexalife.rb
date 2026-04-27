cask "nexalife" do
  version "0.2.0"
  sha256 "c9cdf5fe43411f125298b126a6813b5017d492d17b1026434ef5f13464ba3b54"

  url "https://github.com/Epiphany-Leon/NexaLife/releases/download/v#{version}/NexaLife-macos-v#{version}.zip"
  name "NexaLife"
  name "构筑人生"
  desc "Local-first life operating system for macOS — capture, execute, reflect, and review in one workspace"
  homepage "https://github.com/Epiphany-Leon/NexaLife"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "NexaLife-macos-v#{version}/NexaLife.app"

  zap trash: [
    "~/Library/Application Support/NexaLife",
    "~/Library/Caches/com.lihonggao.NexaLife",
    "~/Library/Preferences/com.lihonggao.NexaLife.plist",
    "~/Library/Saved Application State/com.lihonggao.NexaLife.savedState",
  ]
end
