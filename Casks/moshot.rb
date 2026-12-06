cask "moshot" do
  version "0.3.0"
  sha256 "09581489b8a1231c531190d008ead57f44ec7b5760b6e7e341b27ce3c2bac157"

  url "https://github.com/luozhiyun993/MoShot/releases/download/v#{version}/MoShot-#{version}.zip"
  name "MoShot"
  desc "Record a screen region to GIF or MP4, annotate screenshots, pin images"
  homepage "https://github.com/luozhiyun993/MoShot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "MoShot.app"

  zap trash: [
    "~/Library/Application Support/MoShot",
    "~/Library/Preferences/io.github.luozhiyun993.moshot.plist",
  ]

  caveats <<~EOS
    MoShot is ad-hoc signed and not notarized, so macOS blocks the first launch.
    To allow it, run:
      xattr -dr com.apple.quarantine "#{appdir}/MoShot.app"
  EOS
end
