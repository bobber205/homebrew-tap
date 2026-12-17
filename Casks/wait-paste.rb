cask "wait-paste" do
  version "0.1.18"
  sha256 "5aa31ac506ec81277403c801d4a9807d7a893fadc9a716a40e3b2007080af12c"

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
