cask "wait-paste" do
  version "0.1.23"
  sha256 "d7d25810fa64e6fdeaf0ecf5740fc1f40b540ce4cbec12c39b2daed96e256ab3"

  url "https://github.com/bobber205/wait-paste/releases/download/v#{version}/WaitPaste.dmg"
  name "WaitPaste"
  desc "Fast, native, local-first macOS clipboard manager inspired by Paste"
  homepage "https://github.com/bobber205/wait-paste"

  depends_on macos: ">= :sonoma"

  app "WaitPaste.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/WaitPaste.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/WaitPaste",
    "~/Library/Preferences/local.alexwait.WaitPaste.plist",
  ]
end
