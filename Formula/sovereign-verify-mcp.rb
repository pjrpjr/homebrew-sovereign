class SovereignVerifyMcp < Formula
  desc "Zero-dependency 8-in-1 compliance, FinOps and GPU escrow stdio MCP server"
  homepage "https://pjrpjr.github.io/sovereign-verify-mcp/"
  url "https://github.com/pjrpjr/sovereign-verify-mcp/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "1843d818d27b256d3e67b517555fb395113b2ebcc006a6038f7f57d55d7ba6c4"
  license "MIT"

  depends_on "python@3"

  def install
    libexec.install "sovereign_verify_mcp.py"
    (bin/"sovereign-verify-mcp").write <<~EOS
      #!/bin/sh
      exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/sovereign_verify_mcp.py" "$@"
    EOS
    chmod 0755, bin/"sovereign-verify-mcp"
  end

  test do
    assert_match "sovereign-verify-mcp", shell_output("#{bin}/sovereign-verify-mcp --help")
  end
end
