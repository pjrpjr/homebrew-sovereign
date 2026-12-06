class AiaAnnex4Lite < Formula
  desc "EU AI Act (EU) 2024/1689 High-Risk Annex IV & Art. 12 log chain Ed25519 sealer"
  homepage "https://pjrpjr.github.io/aia-annex4-lite/"
  url "https://github.com/pjrpjr/aia-annex4-lite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "8dabadc8c8045ccadedbc4633c4cb53090390ca1a042207c9eeea1a78de49f60"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    (bin/"aia-annex4").write <<~EOS
      #!/bin/bash
      export PYTHONPATH="#{libexec}"
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" -m adapters.eu_ai_act_annex_iv.ai_act_seal "$@"
    EOS
    chmod 0755, bin/"aia-annex4"
  end

  test do
    system "#{bin}/aia-annex4", "--help"
  end
end
