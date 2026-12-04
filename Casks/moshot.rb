cask "moshot" do
  version "0.1.0"
  sha256 "bb751eacb226ffe637f27b9a0b582d955e79333f5ba0075707e771fbd359c42f"

  url "https://github.com/luozhiyun993/MoShot/releases/download/v#{version}/MoShot-#{version}.zip"
  name "MoShot"
  desc "Record a screen region to a GIF or MP4 ready for chat"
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
