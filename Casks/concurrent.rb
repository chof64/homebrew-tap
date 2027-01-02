cask "concurrent" do
  version "0.1.2"
  sha256 "8af95e20bef3ee60863a7e2dfb031bbfa5378da047248d9def69ecba08c0f1eb"

  url "https://github.com/chof64/concurrent/releases/download/v#{version}/Concurrent-#{version}-arm64.dmg"
  name "Concurrent"
  desc "Orchestrate local and remote AI coding agents"
  homepage "https://github.com/chof64/concurrent"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Concurrent.app"
  binary "#{appdir}/Concurrent.app/Contents/Resources/bin/concurrent"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Concurrent.app"],
                   sudo: false,
                   must_succeed: false,
                   print_stderr: false
  end

  zap trash: [
    "~/Library/Application Support/Concurrent",
    "~/Library/Caches/com.madebydev.concurrent.desktop",
    "~/Library/Caches/com.madebydev.concurrent.desktop.ShipIt",
    "~/Library/Preferences/com.madebydev.concurrent.desktop.plist",
    "~/Library/Saved Application State/com.madebydev.concurrent.desktop.savedState",
  ]
end
