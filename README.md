# homebrew-multisub

[MultiSub](https://github.com/ncchen99/Multisub) 的 Homebrew tap。MultiSub 讓你在 Mac 的 Safari 看 Netflix 時，同時顯示兩種語言的字幕。

```bash
brew install --cask ncchen99/multisub/multisub
```

裝好後打開 MultiSub 一次，再到 Safari「設定 › 延伸功能」啟用它。

更新：`brew upgrade --cask multisub`
移除：`brew uninstall --cask multisub`（加 `--zap` 會一併刪掉設定與快取）

需要搭載 Apple 晶片的 Mac，macOS 15 以上。DMG 已經過 Apple 公證。

`Casks/multisub.rb` 由主專案的 `scripts/make-cask.sh` 產生，每次發版時更新。
