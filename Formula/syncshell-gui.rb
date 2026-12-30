class SyncshellGui < Formula
  desc "Small desktop app for Syncthing"
  homepage "https://github.com/syncshell/syncshell-gui"
  version "0.2.3"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/syncshell/syncshell-gui/releases/download/v0.2.3/syncshell-gui-macos-arm64"
    sha256 "7b8fe6be34d98a85ad1aa37e080a919a8140d0a8752584f929a96f7ad3a9f046"
  end
  on_intel do
    url "https://github.com/syncshell/syncshell-gui/releases/download/v0.2.3/syncshell-gui-macos-x86_64"
    sha256 "ae3d9f6e6c0a9e631fb8f31fe92c283d1dd3a9a3873ac25607ddd553f85f5d21"
  end

  resource "licenses" do
    url "https://github.com/syncshell/syncshell-gui/releases/download/v0.2.3/THIRD-PARTY-LICENSES.txt"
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
