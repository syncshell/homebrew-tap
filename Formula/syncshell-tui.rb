class SyncshellTui < Formula
  desc "Keyboard-first terminal interface for Syncthing"
  homepage "https://github.com/syncshell/syncshell-tui"
  url "https://github.com/syncshell/syncshell-tui/releases/download/v0.1.4/syncshell-tui_0.1.4.tar.gz"
  sha256 "9eb612b81479521c4008e57d51849bd4bb22feafe50fed120f885829323fd26a"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./cmd/syncshell-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/syncshell-tui -version")
  end
end
