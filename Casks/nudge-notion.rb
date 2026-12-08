cask "nudge-notion" do
  version "0.1.0"
  sha256 "c669985a7fd4be5a1aff508baaf6953d00e8ddded100da4f31eb3bc4a31d60a5"

  url "https://github.com/yoshihiko555/Nudge/releases/download/v#{version}/Nudge-#{version}.dmg"
  name "Nudge"
  desc "Menu bar app for Notion tasks"
  homepage "https://github.com/yoshihiko555/Nudge"

  depends_on :macos

  app "Nudge.app"

  # ad-hoc 署名のみで公証していないため、Gatekeeper に止められないようにダウンロード品の印を外す
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Nudge.app"]
  end
end
