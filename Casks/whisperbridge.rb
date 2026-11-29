cask "whisperbridge" do
  version "0.1.0"
  sha256 "5b43a084aac80ee86e1ad8636747b8fdcaac77ece5053b8f4e9e960b6e8693ff"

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
