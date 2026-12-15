cask "moshot" do
  version "0.3.4"
  sha256 "d0d9252feac62f5690017dd1537b9265e83ea3119325cfc8ddba8ceded0ca422"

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
    MoShot is ad-hoc signed and not notarized, so macOS blocks the first launch.
    To allow it, run:
      xattr -dr com.apple.quarantine "#{appdir}/MoShot.app"
  EOS
end
