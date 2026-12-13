cask "whisperbridge" do
  version "0.1.2"
  sha256 "0d38f1117692e58493e277cb4d7a4267dcb5030363d16bfdabb17d2eee501412"

  url "https://github.com/luozhiyun993/WhisperBridge/releases/download/v#{version}/WhisperBridge-#{version}.zip"
  name "WhisperBridge"
  desc "Real-time bilingual captions for meetings and videos"
  homepage "https://github.com/luozhiyun993/WhisperBridge"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "WhisperBridge.app"

  zap trash: [
    "~/Library/Application Support/WhisperBridge",
    "~/Library/Preferences/io.github.luozhiyun993.whisperbridge.plist",
  ]

  caveats <<~EOS
    WhisperBridge is ad-hoc signed and not notarized, so macOS blocks the first launch.
    To allow it, run:
      xattr -dr com.apple.quarantine "#{appdir}/WhisperBridge.app"
  EOS
end
