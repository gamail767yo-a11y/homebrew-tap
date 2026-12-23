class GitDiskDetective < Formula
  desc "Read-only Git storage and reachable-object estimates"
  homepage "https://github.com/gamail767yo-a11y/git-disk-detective"
  url "https://codeload.github.com/gamail767yo-a11y/git-disk-detective/tar.gz/refs/tags/v0.2.0"
  version "0.2.0"
  sha256 "bcfb4aa8927f451e36663c48b5894a79929f7ff7fa7e5d91e8c50797c1662a52"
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
    libexec.install bin/"git-disk-detective"
    (bin/"git-disk-detective").write <<~SH
      #!/bin/sh
      export PATH="#{Formula["git"].opt_bin}:$PATH"
      exec "#{libexec}/git-disk-detective" "$@"
    SH
    chmod 0755, bin/"git-disk-detective"
  end

  test do
    require "json"
    git = Formula["git"].opt_bin/"git"
    system git, "init", "-q", "--template=", "--object-format=sha1", "--ref-format=files"
    (testpath/"dummy.txt").write "synthetic\n"
    system git, "add", "dummy.txt"
    system git, "-c", "user.name=Homebrew", "-c", "user.email=brew@example.invalid",
           "-c", "commit.gpgsign=false", "commit", "-qm", "fixture"
    report = JSON.parse(shell_output("#{bin}/git-disk-detective #{testpath.realpath} --output json"))
    assert_equal 1, report.fetch("schema_version")
    assert_equal false, report.fetch("measurement").fetch("cleanup_performed")
    assert_operator report.fetch("storage").fetch("file_count"), :>, 0
    assert_equal "measured", report.fetch("git").fetch("reachability_status")
  end
end
