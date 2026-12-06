class BessPassportLite < Formula
  desc "EU 2023/1542 Art. 77 BESS SAT meter verifier and 70-field JSON-LD DPP gate"
  homepage "https://pjrpjr.github.io/bess-passport-lite/"
  url "https://github.com/pjrpjr/bess-passport-lite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "31fe74625d1a63f23114b8a26647bbad2132e1031179b55a9698601226d2d704"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "bess_passport_lite.py"
    pkgshare.install "examples"
    (bin/"bess-passport-lite").write <<~EOS
      #!/bin/sh
      exec "#{Formula["python@3.12"].opt_bin}/python3" "#{libexec}/bess_passport_lite.py" "$@"
    EOS
    chmod 0755, bin/"bess-passport-lite"
  end

  test do
    out = shell_output(
      "#{bin}/bess-passport-lite " \
      "--package #{pkgshare}/examples/bess_sat_pass_sungrow.json " \
      "--meter-csv #{pkgshare}/examples/external_meter_pass.csv " \
      "--bms-csv #{pkgshare}/examples/bms_sungrow_pass.csv " \
      "--export-jsonld #{testpath}/dpp.jsonld --format json"
    )
    assert_match "\"escrow_verdict\": \"ESCROW_RELEASE_APPROVED\"", out
    assert_path_exists testpath/"dpp.jsonld"
  end
end
