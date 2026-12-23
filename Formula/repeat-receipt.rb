class RepeatReceipt < Formula
  desc "Find repeated results in explicit offline diagnostic captures"
  homepage "https://github.com/gamail767yo-a11y/repeat-receipt"
  url "https://codeload.github.com/gamail767yo-a11y/repeat-receipt/tar.gz/refs/tags/v0.2.0"
  version "0.2.0"
  sha256 "7f12a9752e28a8b344e4aa67c4eaeb80816656f0f44908ccd527f7932cb04da7"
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
    require "json"
    report = JSON.parse(shell_output("#{bin}/repeat-receipt --demo --output json"))
    assert_equal 1, report.fetch("schema_version")
    assert_operator report.fetch("processed_events"), :>, 0
  end
end
