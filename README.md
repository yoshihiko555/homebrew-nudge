# Homebrew Tap for Nudge

このリポジトリは Nudge の Homebrew Cask を提供します。

## 使い方

```sh
brew tap yoshihiko555/nudge
brew install --cask nudge-notion
```

## リリース更新

1. GitHub Releases に DMG をアップロード
2. `Casks/nudge-notion.rb` の `version` と `sha256` を更新（`sha256` は Nudge リポジトリの `task dmg:sha256 VERSION=x.y.z` で出る）

