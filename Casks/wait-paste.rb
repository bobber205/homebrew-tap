cask "wait-paste" do
  version "0.1.13"
  sha256 "de13546b10afe02c061b17b91af318413b45403946d783a3930b48e5abcd21e8"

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
