class Feedlock45zLite < Formula
  desc "IRC 45Z North America feedstock mass-balance and GREET .xlsx auditor"
  homepage "https://pjrpjr.github.io/feedlock-45z-lite/"
  url "https://github.com/pjrpjr/feedlock-45z-lite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "55123365f1f682c527780c4086eaa621f758194165ca4d778f2dbbb0252df0ab"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "feedlock_45z_lite.py"
    pkgshare.install "examples"
    (bin/"feedlock-45z-lite").write <<~EOS
      #!/bin/sh
      exec "#{Formula["python@3.12"].opt_bin}/python3" "#{libexec}/feedlock_45z_lite.py" "$@"
    EOS
    chmod 0755, bin/"feedlock-45z-lite"
  end

  test do
    out = shell_output(
      "#{bin}/feedlock-45z-lite " \
      "--package #{pkgshare}/examples/q4_2026_pass_north_america.json " \
      "--greet-xlsx #{pkgshare}/examples/sample_45zcf_greet_2026.xlsx --format json"
    )
    assert_match "\"exit_code\": 0", out
  end
end
