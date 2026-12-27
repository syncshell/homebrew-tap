class SyncshellTui < Formula
  desc "Keyboard-first terminal interface for Syncthing"
  homepage "https://github.com/syncshell/syncshell-tui"
  url "https://github.com/syncshell/syncshell-tui/releases/download/v0.1.1/syncshell-tui_0.1.1.tar.gz"
  sha256 "95c12b0a192cd46492e589d6e0c5902bed2aff1c134b9fc810e851edf77cdd97"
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
