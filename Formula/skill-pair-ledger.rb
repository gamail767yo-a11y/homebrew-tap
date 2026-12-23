class SkillPairLedger < Formula
  desc "Compare matched, recorded skill-on and skill-off evaluation outcomes"
  homepage "https://github.com/gamail767yo-a11y/skill-pair-ledger"
  url "https://codeload.github.com/gamail767yo-a11y/skill-pair-ledger/tar.gz/refs/tags/v0.2.1"
  version "0.2.1"
  sha256 "7af54c229ea0555e40cf91eb8970ada54a9c0e9c5bfa69b1d14679e249b258b4"
  license "MIT"

  depends_on "python@3.12"

  deny_network_access!

  def install
    libexec.install "src"
    (bin/"skill-pair-ledger").write <<~SH
      #!/bin/sh
      export PYTHONPATH="#{libexec}/src"
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" -s -P -m skillscore "$@"
    SH
    chmod 0755, bin/"skill-pair-ledger"
  end

  test do
    require "json"
    report = JSON.parse(shell_output("#{bin}/skill-pair-ledger demo --fixture mixed --format json"))
    assert_equal 1, report.fetch("schema_version")
  end
end
