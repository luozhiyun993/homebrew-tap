cask "moshot" do
  version "0.2.0"
  sha256 "a8059295afe4a31f73cc79d80c820d9f0edefca2a165d7cb0b1ba13be0e10041"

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
