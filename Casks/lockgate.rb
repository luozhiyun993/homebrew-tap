cask "lockgate" do
  version "0.7.0"
  sha256 "b1d6cc06935e589ab437b3179b7113fee1470fc3af4401230bd9b02fc5c4ab2d"

  url "https://github.com/luozhiyun993/lockgate/releases/download/v#{version}/Lockgate-#{version}-macOS-universal.dmg"
  name "Lockgate"
  desc "Gate for Claude agents with proxy, exit IP and launch checks"
  homepage "https://github.com/luozhiyun993/lockgate"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Lockgate.app"

  zap trash: "~/Library/Application Support/Lockgate"

  caveats <<~EOS
    Lockgate is ad-hoc signed and not notarized, so macOS blocks the first launch.
    To allow it, run:
      xattr -dr com.apple.quarantine "#{appdir}/Lockgate.app"
  EOS
end
