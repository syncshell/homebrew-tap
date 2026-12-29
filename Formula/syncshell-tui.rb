class SyncshellTui < Formula
  desc "Keyboard-first terminal interface for Syncthing"
  homepage "https://github.com/syncshell/syncshell-tui"
  url "https://github.com/syncshell/syncshell-tui/releases/download/v0.1.6/syncshell-tui_0.1.6.tar.gz"
  sha256 "b54cde2b1c37ef63c90a5d632cf6ca9941c58166d785af024b2dc5f0e9e1c883"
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
