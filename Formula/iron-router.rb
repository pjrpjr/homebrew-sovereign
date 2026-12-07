class IronRouter < Formula
  desc "Zero-dependency OpenAI cost-routing proxy (60-95% LLM savings), Ed25519 clearing & STDIO MCP"
  homepage "https://pjrpjr.github.io/iron-atoms/"
  url "https://github.com/pjrpjr/iron-atoms/releases/download/v2.2.2/iron_atoms_core-2.2.2.tar.gz"
  sha256 "e6eb10ac28dca37f4b975bc147344c4c3ed9eb0d888a8f4523cb3d85525f301f"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "src/iron_atoms_core"
    ["iron-router", "iron-atoms-core"].each do |cmd|
      (bin/cmd).write <<~EOS
        #!/bin/bash
        export PYTHONPATH="#{libexec}"
        exec "#{Formula["python@3.12"].opt_bin}/python3.12" -m iron_atoms_core "$@"
      EOS
      chmod 0755, bin/cmd
    end
  end

  test do
    assert_match "2.2.2", shell_output("#{bin}/iron-router doctor")
    quote = shell_output("#{bin}/iron-router clearing-quote --model anthropic/claude-sonnet-4.6 --monthly-requests 200000")
    assert_match "\"saved_pct\"", quote
  end
end
