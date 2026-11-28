cask "findercut" do
  version "1.0.4"
  sha256 "8e8b5f43e0d57ed53a8b82be3805be4a18d3fe65d63e50d98af77a1d97805bc9"

  url "https://github.com/baractald/FinderCut/releases/download/v#{version}/FinderCut-v#{version}-arm64.dmg",
      verified: "github.com/baractald/FinderCut/"
  name "FinderCut"
  desc "Menu bar utility for Cmd+X cut and Cmd+V move in Finder"
  homepage "https://findercut.oneman.work/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "FinderCut.app"

  uninstall quit: "work.oneman.FinderCut"

  zap trash: [
    "~/Library/Caches/work.oneman.FinderCut",
    "~/Library/HTTPStorages/work.oneman.FinderCut",
    "~/Library/Preferences/work.oneman.FinderCut.plist",
  ]
end
