class AgentPreflight < Formula
  desc "Check local dev-server listener checkout evidence"
  homepage "https://github.com/gamail767yo-a11y/agent-preflight"
  url "https://codeload.github.com/gamail767yo-a11y/agent-preflight/tar.gz/refs/tags/v0.2.0"
  version "0.2.0"
  sha256 "ede45f722a0351e6479d0c973ac11af5ae372efd11fb36599900f1d6329c9d01"
  license "MIT"

  depends_on :linux
  depends_on "go" => :build
  depends_on "git"

  deny_network_access!

  def install
    system "go", "build", "-buildvcs=false", *std_go_args(output: bin/"agent-preflight"), "./cmd/agent-preflight"
  end

  test do
    assert_equal "0.2.0", shell_output("#{bin}/agent-preflight --version").strip
    assert_match "Invalid arguments", shell_output("#{bin}/agent-preflight --project . --port 0 2>&1", 2)
  end
end
