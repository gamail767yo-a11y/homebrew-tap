class Rulediff < Formula
  desc "Compare scoped repository instructions across committed Git revisions"
  homepage "https://github.com/gamail767yo-a11y/rulediff"
  url "https://codeload.github.com/gamail767yo-a11y/rulediff/tar.gz/refs/tags/v0.2.0"
  version "0.2.0"
  sha256 "e9489860b7c633b0f374f6c985cbcf4c9b8de822f4ee11dc8e73b8f88abec0b6"
  license "MIT"

  depends_on "rust" => :build
  depends_on "git"

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
    # The applications deliberately clear their Git subprocess environment.
    # Homebrew's internal Git shim requires HOMEBREW_LIBRARY, so use the
    # declared Git dependency's actual executable instead of that shim.
    libexec.install bin/"rulediff"
    (bin/"rulediff").write <<~SH
      #!/bin/sh
      export PATH="#{Formula["git"].opt_bin}:$PATH"
      exec "#{libexec}/rulediff" "$@"
    SH
    chmod 0755, bin/"rulediff"
  end

  test do
    require "json"
    git = Formula["git"].opt_bin/"git"
    system git, "init", "-q", "--template=", "--object-format=sha1", "--ref-format=files"
    (testpath/"AGENTS.md").write "synthetic\n"
    system git, "add", "AGENTS.md"
    system git, "-c", "user.name=Homebrew", "-c", "user.email=brew@example.invalid",
           "-c", "commit.gpgsign=false", "commit", "-qm", "fixture"
    report = JSON.parse(shell_output("#{bin}/rulediff compare --repo #{testpath.realpath} --base HEAD --candidate HEAD --directory . --format json"))
    assert_equal 1, report.fetch("schema_version")
    assert_equal true, report.fetch("complete")
    assert_equal "AGENTS.md", report.fetch("candidate").fetch("rows").first.fetch("path")
    assert_empty report.fetch("changes")
  end
end
