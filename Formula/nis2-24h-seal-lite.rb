class Nis224hSealLite < Formula
  desc "EU NIS2 (EU) 2022/2555 Art. 23 24h/72h/1m incident Ed25519 sealer"
  homepage "https://pjrpjr.github.io/nis2-24h-seal-lite/"
  url "https://github.com/pjrpjr/nis2-24h-seal-lite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "61710a31bf27363261714fda27dfccb509a45d29fbd4af88056cda8a71d6f528"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    (bin/"nis2-seal").write <<~EOS
      #!/bin/bash
      export PYTHONPATH="#{libexec}"
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" -m adapters.eu_nis2_incident_seal.nis2_seal "$@"
    EOS
    chmod 0755, bin/"nis2-seal"
  end

  test do
    system "#{bin}/nis2-seal", "--help"
  end
end
