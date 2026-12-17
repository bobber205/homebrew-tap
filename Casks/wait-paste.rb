cask "wait-paste" do
  version "0.1.22"
  sha256 "75332c72af5950b7d18c33075235e78567dc00b717dc317e3d094d9ca9a4c21e"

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
