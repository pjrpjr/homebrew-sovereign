class Machlog1230Lite < Formula
  desc "EU Machinery Reg 2023/1230 & CRA 2024/2847 PLC baseline and SBOM/VEX gate"
  homepage "https://pjrpjr.github.io/machlog-1230-lite/"
  url "https://github.com/pjrpjr/machlog-1230-lite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d53ceec10cf6f7333486146fb677ee737702cc5a011a440b9586f05e9f6f70a4"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "machlog_1230_lite.py"
    pkgshare.install "examples"
    (bin/"machlog-1230-lite").write <<~EOS
      #!/bin/sh
      exec "#{Formula["python@3.12"].opt_bin}/python3" "#{libexec}/machlog_1230_lite.py" "$@"
    EOS
    chmod 0755, bin/"machlog-1230-lite"
  end

  test do
    out = shell_output(
      "#{bin}/machlog-1230-lite " \
      "--package #{pkgshare}/examples/line_pass_sat_ear.json " \
      "--export #{pkgshare}/examples/siemens_tia_fat.xml " \
      "--export #{pkgshare}/examples/beckhoff_twinsafe_fat.xml " \
      "--export #{pkgshare}/examples/pilz_pnoz_fat.xml " \
      "--baseline #{pkgshare}/examples/fat_baseline_snapshot.json " \
      "--sbom #{pkgshare}/examples/sbom_cyclonedx_1_6.json " \
      "--vex #{pkgshare}/examples/vex_openvex_clean.json " \
      "--format json"
    )
    assert_match "\"annex_iv_machinery_gap_cnt\": 0", out
  end
end
