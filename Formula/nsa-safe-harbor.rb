class NsaSafeHarbor < Formula
  desc "HIPAA Safe Harbor X12 835/837P de-identifier and $15 NSA-IDR estimator"
  homepage "https://pjrpjr.github.io/nsa-safe-harbor/"
  url "https://github.com/pjrpjr/nsa-safe-harbor/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "9c69ed98a44a6bba4d1cb9c77ceef91abb67cb6f6cb027c8f03cfda73c2f3b22"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "nsa_safe_harbor.py"
    pkgshare.install "examples"
    (bin/"nsa-safe-harbor").write <<~EOS
      #!/bin/sh
      exec "#{Formula["python@3.12"].opt_bin}/python3" "#{libexec}/nsa_safe_harbor.py" "$@"
    EOS
    chmod 0755, bin/"nsa-safe-harbor"
  end

  test do
    out = shell_output(
      "#{bin}/nsa-safe-harbor " \
      "--input #{pkgshare}/examples/sample_x12_835_synthetic_phi.edi " \
      "--output #{testpath}/scrubbed.edi --format json"
    )
    assert_match "\"tool\": \"nsa-safe-harbor\"", out
    assert_path_exists testpath/"scrubbed.edi"
  end
end
