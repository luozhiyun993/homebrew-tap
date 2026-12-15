cask "dailyarch" do
  version "0.4.3"
  sha256 "8bdd52d87ff4fb2b92a63b2fe77e0d2d0a1d6d0c4ded0448741a370c0d5be0ce"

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
