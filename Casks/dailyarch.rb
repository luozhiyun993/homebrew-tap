cask "dailyarch" do
  version "0.6.1"
  sha256 "62cb3d0cf6fb44b69dac4a57bfd9ace21ab478afe574437b090a3d6fc81ea2f6"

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
    Daily Arch opens with a default server. You can change it to your own
    Daily Arch server on the start page.

    Daily Arch is ad-hoc signed and not notarized, so macOS blocks the first launch.
    To allow it, run:
      xattr -dr com.apple.quarantine "#{appdir}/DailyArch.app"
  EOS
end
