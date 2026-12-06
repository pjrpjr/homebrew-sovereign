class GridbondProofLite < Formula
  desc "ERCOT SB 6 and FERC 2023-A interconnection security and GeoJSON verifier CLI"
  homepage "https://pjrpjr.github.io/gridbond-proof-lite/"
  url "https://github.com/pjrpjr/gridbond-proof-lite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "1eefbaecab756c550a4813d1739c97f10b2d322372debd725b1bafcac832690b"
  license "MIT"

  depends_on "python@3"

  def install
    libexec.install "gridbond_proof_lite.py"
    pkgshare.install "examples"
    (bin/"gridbond-proof-lite").write <<~EOS
      #!/bin/sh
      exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/gridbond_proof_lite.py" "$@"
    EOS
    chmod 0755, bin/"gridbond-proof-lite"
  end

  test do
    assert_match "gridbond-proof-lite", shell_output("#{bin}/gridbond-proof-lite --help")
  end
end
