cask "concurrent" do
  version "0.1.1"
  sha256 "31304847974f8828a8337536ca710c66f14d4769f3c309f668c0b131c80c7eda"

  url "https://github.com/chof64/concurrent/releases/download/v#{version}/Concurrent-#{version}-arm64.dmg"
  name "Concurrent"
  desc "Orchestrate local and remote AI coding agents"
  homepage "https://github.com/chof64/concurrent"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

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
