cask "dailyarch" do
  version "0.3.0"
  sha256 "4a1a36e61ab59797ec550848e2239eafd349843aa21f8680c5f9b4bb14ad448f"

  url "https://github.com/luozhiyun993/homebrew-tap/releases/download/dailyarch-v#{version}/DailyArch-#{version}.zip"
  name "Daily Arch"
  name "日拱"
  desc "Daily English reading and review with on-device read-aloud"
  homepage "https://github.com/luozhiyun993/homebrew-tap"

  livecheck do
    url "https://github.com/luozhiyun993/homebrew-tap.git"
    regex(/^dailyarch-v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :sequoia

  app "DailyArch.app"

  zap trash: "~/Library/Containers/dev.dailyarch.app"

  caveats <<~EOS
    Daily Arch needs a Daily Arch server to connect to.

    Daily Arch is ad-hoc signed and not notarized, so macOS blocks the first launch.
    To allow it, run:
      xattr -dr com.apple.quarantine "#{appdir}/DailyArch.app"
  EOS
end
