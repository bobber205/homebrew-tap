cask "wait-paste" do
  version "0.1.21"
  sha256 "143348c53149707f047acee2eb86c1db399f42243e04d4b17effbc749ae574c3"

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
