# Homebrew Cask：OpenList 影视重命名（macOS GUI 版，SwiftUI）
#
# 安装：
#   brew tap kobaridev/openlist-episode-renamer
#   brew install --cask openlist-renamer
#
# 每次发版后需更新 version 和 sha256（对应 mobile 仓库 Release 里的
# OpenListRenamer-macos.zip）。注意：Release 还在 Draft 时资产下不了，
# 正式发布后这个 cask 才能装。
cask "openlist-renamer" do
  version "3.5.0"
  sha256 "985fa641cb8febd1c2dbf8be472878d31003e01adcdb8c84ed280567e7b579b6"

  url "https://github.com/kobaridev/openlist-episode-renamer-mobile/releases/download/v#{version}/OpenListRenamer-macos.zip"
  name "OpenList 影视重命名"
  desc "Batch-rename TV/movie files on an OpenList server by TMDB standards"
  homepage "https://github.com/kobaridev/openlist-episode-renamer-mobile"

  depends_on macos: ">= :sonoma"

  app "OpenListRenamer.app"

  zap trash: [
    "~/Library/Preferences/dev.kobari.renamer.plist",
    "~/Library/Saved Application State/dev.kobari.renamer.savedState",
  ]

  caveats <<~EOS
    未签名应用，首次打开被 Gatekeeper 拦截时：
    右键点击 OpenListRenamer.app → 打开；
    或执行: xattr -dr com.apple.quarantine /Applications/OpenListRenamer.app
  EOS
end
