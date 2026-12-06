class SovereignVerifyMcp < Formula
  desc "Zero-dep 10-tool pure Python stdlib MCP Server for 2026-2028 compliance & FinOps"
  homepage "https://pjrpjr.github.io/sovereign-verify-mcp/"
  url "https://github.com/pjrpjr/sovereign-verify-mcp/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "023fe1a0c8ce0d0f497f7f0c97abdf3eef2785a15be6cb570b2b72a83a94e6f3"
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
