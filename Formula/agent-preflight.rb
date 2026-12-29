class AgentPreflight < Formula
  desc "Check local dev-server listener checkout evidence"
  homepage "https://github.com/gamail767yo-a11y/agent-preflight"
  url "https://codeload.github.com/gamail767yo-a11y/agent-preflight/tar.gz/refs/tags/v0.2.1"
  version "0.2.1"
  sha256 "8d06bfd822f57141a2dfe2fffe750645247ac35df67767059f60d534bd858d0f"
  license "MIT"

  depends_on :linux
  depends_on "go" => :build
  depends_on "git"

  deny_network_access!

  def install
    system "go", "build", "-buildvcs=false", *std_go_args(output: bin/"agent-preflight"), "./cmd/agent-preflight"
  end

  test do
    assert_equal "0.2.1", shell_output("#{bin}/agent-preflight --version").strip
    assert_match "Invalid arguments", shell_output("#{bin}/agent-preflight --project . --port 0 2>&1", 2)
  end
end
