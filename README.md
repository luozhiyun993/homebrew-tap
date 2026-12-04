# luozhiyun993 Tap

Homebrew tap for [Lockgate](https://github.com/luozhiyun993/lockgate),
[WhisperBridge](https://github.com/luozhiyun993/WhisperBridge) and
[MoShot](https://github.com/luozhiyun993/MoShot).

## Install

```sh
brew install --cask luozhiyun993/tap/lockgate
brew install --cask luozhiyun993/tap/whisperbridge
brew install --cask luozhiyun993/tap/moshot
```

Homebrew 7 and later only load third-party taps you have trusted. If the
commands above are refused, run this first:

```sh
brew trust luozhiyun993/tap
```

All three apps are ad-hoc signed and not notarized, so macOS blocks the first launch.
To allow it:

```sh
xattr -dr com.apple.quarantine /Applications/Lockgate.app
xattr -dr com.apple.quarantine /Applications/WhisperBridge.app
xattr -dr com.apple.quarantine /Applications/MoShot.app
```

## Upgrade and uninstall

```sh
brew upgrade --cask lockgate
brew uninstall --cask lockgate
```

Replace `lockgate` with `whisperbridge` or `moshot` for the other apps.
