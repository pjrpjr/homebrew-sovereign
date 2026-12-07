class Sec8kCyberLite < Formula
  desc "US SEC Form 8-K Item 1.05 4-business-day disclosure Ed25519 sealer"
  homepage "https://pjrpjr.github.io/sec-8k-cyber-lite/"
  url "https://github.com/pjrpjr/sec-8k-cyber-lite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "69b881e135b9bd7a2b76c00adadfffae6d722b90ef972b49bf63efb3ad410802"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    (bin/"sec-8k-seal").write <<~EOS
      #!/bin/bash
      export PYTHONPATH="#{libexec}"
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" -m adapters.sec_cyber_8k_seal.sec_8k_seal "$@"
    EOS
    chmod 0755, bin/"sec-8k-seal"
  end

  test do
    system "#{bin}/sec-8k-seal", "--help"
  end
end
