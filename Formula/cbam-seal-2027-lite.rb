class CbamSeal2027Lite < Formula
  desc "EU CBAM 2027 definitive surrender & 50t Omnibus de minimis Ed25519 sealer"
  homepage "https://pjrpjr.github.io/cbam-seal-2027-lite/"
  url "https://github.com/pjrpjr/cbam-seal-2027-lite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3b9ed5effe281b592e4e9c98b92d31a3f4da586ff9ee16abce83798b5dbc357d"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    (bin/"cbam-seal").write <<~EOS
      #!/bin/bash
      export PYTHONPATH="#{libexec}"
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" -m adapters.eu_cbam_surrender_seal.cbam_seal "$@"
    EOS
    chmod 0755, bin/"cbam-seal"
  end

  test do
    system "#{bin}/cbam-seal", "--help"
  end
end
