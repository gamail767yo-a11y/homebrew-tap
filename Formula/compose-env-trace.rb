class ComposeEnvTrace < Formula
  desc "Trace Docker Compose variable precedence without exposing values"
  homepage "https://github.com/gamail767yo-a11y/compose-env-trace"
  url "https://codeload.github.com/gamail767yo-a11y/compose-env-trace/tar.gz/refs/tags/v0.3.0"
  version "0.3.0"
  sha256 "fde266d49e1473c64d1552e8a9f7b0b4c8e30bd00e5f6b36a1e86d28fd649c73"
  license "MIT"

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    (testpath/"compose.yaml").write <<~YAML
      services:
        web:
          image: busybox
          environment:
            BREW_TRACE_PROBE: dummy-proof-value
    YAML
    output = shell_output("#{bin}/compose-env-trace web BREW_TRACE_PROBE -f compose.yaml")
    assert_match "web.BREW_TRACE_PROBE: nonempty", output
    refute_match "dummy-proof-value", output
  end
end
