class HumangateAdmtLite < Formula
  desc "Kovel-privileged ADMT synthetic canary & human review verifier"
  homepage "https://pjrpjr.github.io/humangate-admt-lite/"
  url "https://github.com/pjrpjr/humangate-admt-lite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "25d03dcb21bd02bc8bd8a2a99d6b67cf2fa5e7efb94ea634d8c7a109c9a8d76f"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "humangate_admt_lite.py"
    pkgshare.install "examples"
    (bin/"humangate-admt-lite").write <<~EOS
      #!/bin/sh
      exec "#{Formula["python@3.12"].opt_bin}/python3" "#{libexec}/humangate_admt_lite.py" "$@"
    EOS
    chmod 0755, bin/"humangate-admt-lite"
  end

  test do
    out = shell_output(
      "#{bin}/humangate-admt-lite " \
      "--audit-json #{pkgshare}/examples/admt_pass_meaningful_review.json --format json"
    )
    assert_match "\"attestation_pass\": true", out
  end
end
