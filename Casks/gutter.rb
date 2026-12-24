cask "gutter" do
  version "0.3.2"
  sha256 "4ca0dfc5f90d8a56a3380077dfe5ffd328736df9b0c38117ea631cee8f587fb9"

  url "https://github.com/jleitaom/gutter/releases/download/v#{version}/Gutter-#{version}.zip"
  name "Gutter"
  desc "Fit new windows beside the Stage Manager strip"
  homepage "https://github.com/jleitaom/gutter"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Gutter updates itself with Sparkle.
  auto_updates true
  depends_on macos: :sonoma

  app "Gutter.app"

  uninstall quit: "io.github.jleitaom.gutter"

  zap trash: [
    "~/Library/Caches/io.github.jleitaom.gutter",
    "~/Library/HTTPStorages/io.github.jleitaom.gutter",
    "~/Library/Preferences/io.github.jleitaom.gutter.plist",
  ]
end
