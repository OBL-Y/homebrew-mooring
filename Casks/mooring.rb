cask "mooring" do
  version "0.1.2"
  sha256 "f3eeca217eaac34f34723f6f2f36e34e1ed86e8555fd384c258ebca3c8f3889b"

  url "https://github.com/OBL-Y/Mooring/releases/download/v#{version}/Mooring_#{version.sub(/-.*/, "")}_universal.dmg"
  name "Mooring"
  desc "Puts your windows back where they were when you redock your laptop"
  homepage "https://github.com/OBL-Y/Mooring"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Mooring.app"

  uninstall launchctl: "Mooring",
            quit:      "io.github.obl-y.mooring",
            delete:    "~/Library/LaunchAgents/Mooring.plist"

  zap trash: [
    "~/Library/Application Support/io.github.obl-y.mooring",
    "~/Library/Caches/io.github.obl-y.mooring",
    "~/Library/Logs/io.github.obl-y.mooring",
    "~/Library/WebKit/io.github.obl-y.mooring",
  ]

  caveats <<~EOS
    Mooring isn't notarized by Apple yet. The first time you open it, go to
    System Settings › Privacy & Security and click Open Anyway, then allow
    Mooring under Accessibility so it can move windows.
  EOS
end
