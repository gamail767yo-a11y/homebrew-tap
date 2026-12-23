class RenderReceipt < Formula
  desc "Analyze saved GPU readings and sampling coverage offline"
  homepage "https://github.com/gamail767yo-a11y/renderreceipt"
  url "https://github.com/gamail767yo-a11y/renderreceipt/releases/download/v0.2.0/renderreceipt-v0.2.0-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "22094ef61f97d0f430b25f8a26424004e738b01668fc72246bfb2547830e53a5"
  license "MIT"

  depends_on macos: :ventura
  depends_on arch: :arm64

  def install
    libexec.install "render-receipt", "RenderReceipt_RenderReceiptCLI.bundle"
    bin.write_exec_script libexec/"render-receipt"
  end

  test do
    require "json"
    report = JSON.parse(shell_output("#{bin}/render-receipt --demo"))
    assert_equal 1, report.fetch("schema_version")
    assert_equal 3000, report.fetch("energy").fetch("coverage_ms")
  end
end
