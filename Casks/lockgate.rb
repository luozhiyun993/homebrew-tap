cask "lockgate" do
  version "0.6.1"
  sha256 "1ef27a2c8287d3416db11cefda22d677013aac08282debc4a60e56b0bf840b5a"

  url "https://github.com/luozhiyun993/lockgate/releases/download/v#{version}/Lockgate-#{version}-macOS-universal.dmg"
  name "Lockgate"
  desc "Gate for Claude agents with proxy, exit IP and launch checks"
  homepage "https://github.com/luozhiyun993/lockgate"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Lockgate.app"

  zap trash: "~/Library/Application Support/Lockgate"

  caveats <<~EOS
    Lockgate is ad-hoc signed and not notarized, so macOS blocks the first launch.
    To allow it, run:
      xattr -dr com.apple.quarantine "#{appdir}/Lockgate.app"
  EOS
end
