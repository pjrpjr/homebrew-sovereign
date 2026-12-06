class MacrGate48eLite < Formula
  desc "OBBBA and IRS Notice 2026-15 48E/45Y/45X PFE MACR safe harbor auditor CLI"
  homepage "https://pjrpjr.github.io/macr-gate-48e-lite/"
  url "https://github.com/pjrpjr/macr-gate-48e-lite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "9cdcb35afc8fcef202194b235235d60fcaabd94168ce75a26518b017a7f2ebef"
  license "MIT"

  depends_on "python@3"

  def install
    libexec.install "macr_gate_48e_lite.py"
    pkgshare.install "examples"
    (bin/"macr-gate-48e-lite").write <<~EOS
      #!/bin/sh
      exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/macr_gate_48e_lite.py" "$@"
    EOS
    chmod 0755, bin/"macr-gate-48e-lite"
  end

  test do
    assert_match "macr-gate-48e-lite", shell_output("#{bin}/macr-gate-48e-lite --help")
  end
end
