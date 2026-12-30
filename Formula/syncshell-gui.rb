class SyncshellGui < Formula
  desc "Small desktop app for Syncthing"
  homepage "https://github.com/syncshell/syncshell-gui"
  version "0.2.2"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/syncshell/syncshell-gui/releases/download/v0.2.2/syncshell-gui-macos-arm64"
    sha256 "a25fac5c05b81ef04129faf13ccfca7f6ec024add0a56059b7bc1078b5be7449"
  end
  on_intel do
    url "https://github.com/syncshell/syncshell-gui/releases/download/v0.2.2/syncshell-gui-macos-x86_64"
    sha256 "f1d7b7c06e1517fa89e85403f351f7ab3887c63bd400bdbe841a8894a11950b0"
  end

  resource "licenses" do
    url "https://github.com/syncshell/syncshell-gui/releases/download/v0.2.2/THIRD-PARTY-LICENSES.txt"
    sha256 "b085851df58dd3d5b1822e14567db090bc37d94175cca85c58eb19d52161afc7"
  end

  def install
    bin.install Dir["syncshell-gui-macos-*"].first => "syncshell-gui"
    doc.install resource("licenses")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/syncshell-gui -version")
  end
end
