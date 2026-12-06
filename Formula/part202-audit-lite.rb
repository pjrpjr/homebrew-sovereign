class Part202AuditLite < Formula
  desc "Passive DOJ 28 CFR Part 202 /ads.txt & sellers.json exposure auditor"
  homepage "https://pjrpjr.github.io/part202-audit-lite/"
  url "https://github.com/pjrpjr/part202-audit-lite/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "d57ba91cd83f39ae30555250b1d027ed629d1b2fbe5e23e240cbccbeef635700"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "part202_audit.py"
    pkgshare.install "examples"
    (bin/"part202-audit-lite").write <<~EOS
      #!/bin/sh
      exec "#{Formula["python@3.12"].opt_bin}/python3" "#{libexec}/part202_audit.py" "$@"
    EOS
    chmod 0755, bin/"part202-audit-lite"
  end

  test do
    out = shell_output(
      "#{bin}/part202-audit-lite " \
      "--offline-fixture #{pkgshare}/examples/sample_ads.txt " \
      "--sellers-fixture applovin.com=#{pkgshare}/examples/sample_sellers_applovin.json " \
      "--json --out-dir #{testpath}/out"
    )
    assert_match "part202.audit_lite.v1", out
    assert_path_exists testpath/"out/audit_report.json"
  end
end
