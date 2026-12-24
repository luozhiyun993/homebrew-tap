cask "moshot" do
  version "0.3.6"
  sha256 "a7696af3ffa861884e06d7fb83143099d12f7e4d64b4edfa9b8fc7c1f1ba700b"

  url "https://github.com/luozhiyun993/MoShot/releases/download/v#{version}/MoShot-#{version}.zip"
  name "MoShot"
  desc "Record a screen region to GIF or MP4, annotate screenshots, pin images"
  homepage "https://github.com/luozhiyun993/MoShot"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "MoShot.app"

  zap trash: [
    "~/Library/Application Support/MoShot",
    "~/Library/Logs/MoShot",
    "~/Library/Preferences/io.github.luozhiyun993.moshot.plist",
  ]

  caveats <<~EOS
    MoShot is self-signed and not notarized, so macOS blocks the first launch.
    To allow it, run:
      xattr -dr com.apple.quarantine "#{appdir}/MoShot.app"
  EOS
end
