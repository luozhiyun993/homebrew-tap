cask "dailyarch" do
  version "0.6.0"
  sha256 "c0388e2a7653bc62ff9a41bffb01700b5231be3a057b0b62fad4ec4c69ec6995"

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
