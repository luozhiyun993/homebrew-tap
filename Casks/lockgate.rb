cask "lockgate" do
  version "0.5.4"
  sha256 "a1ec14f56e5f0500920957d092a6cfa6965a1337e121ca55fc6c4beb1c83d1cf"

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
