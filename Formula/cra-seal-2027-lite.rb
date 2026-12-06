class CraSeal2027Lite < Formula
  desc "EU CRA 2024/2847 CycloneDX/SPDX SBOM Merkle & Art. 14 SLA Ed25519 sealer"
  homepage "https://pjrpjr.github.io/cra-seal-2027-lite/"
  url "https://github.com/pjrpjr/cra-seal-2027-lite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "628724eb1c4f3ad00f220251f20fe457fb0aa30332642d25b4fde7d94143fbb7"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    (bin/"cra-seal").write <<~EOS
      #!/bin/bash
      export PYTHONPATH="#{libexec}"
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" -m adapters.eu_cra_sbom_seal.cra_seal "$@"
    EOS
    chmod 0755, bin/"cra-seal"
  end

  test do
    system "#{bin}/cra-seal", "--help"
  end
end
