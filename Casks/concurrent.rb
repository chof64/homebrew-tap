cask "concurrent" do
  version "0.1.4"
  sha256 "c8a9841a9bf4fe73d0577e4e928c4459a1e658189a2038db2112ee5b70272e78"

  url "https://github.com/chof64/concurrent/releases/download/v#{version}/Concurrent-#{version}-arm64.dmg"
  name "Concurrent"
  desc "Orchestrate local and remote AI coding agents"
  homepage "https://github.com/chof64/concurrent"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Concurrent.app"
  binary "#{appdir}/Concurrent.app/Contents/Resources/bin/concurrent"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Concurrent.app"],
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
