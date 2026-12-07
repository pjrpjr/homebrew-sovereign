class SovereignVerifyMcp < Formula
  desc "Zero-dep 14-tool pure Python stdlib MCP Server for 2026-2028 compliance & FinOps"
  homepage "https://pjrpjr.github.io/sovereign-verify-mcp/"
  url "https://github.com/pjrpjr/sovereign-verify-mcp/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "37e864a2a3a771fcf6635188c90c401f42a23d028492cfc6eb2b2f4e0ea734d1"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    (bin/"sovereign-verify-mcp").write <<~EOS
      #!/bin/bash
      export PYTHONPATH="#{libexec}"
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" -m sovereign_verify_mcp "$@"
    EOS
    chmod 0755, bin/"sovereign-verify-mcp"
  end

  test do
    system "#{bin}/sovereign-verify-mcp", "--help"
  end
end
