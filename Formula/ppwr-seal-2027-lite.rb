class PpwrSeal2027Lite < Formula
  desc "EU PPWR 2025/40 food-contact PFAS, formulation-drift and Art.39 DoC CLI"
  homepage "https://pjrpjr.github.io/ppwr-seal-2027-lite/"
  url "https://github.com/pjrpjr/ppwr-seal-2027-lite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "bee8a3524efa89a888608d775f6c3e0f54a4b47f98d1614ee2155b4e069377fd"
  license "MIT"

  depends_on "python@3"

  def install
    libexec.install "ppwr_seal_2027_lite.py"
    pkgshare.install "examples"
    (bin/"ppwr-seal-2027-lite").write <<~EOS
      #!/bin/sh
      exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/ppwr_seal_2027_lite.py" "$@"
    EOS
    chmod 0755, bin/"ppwr-seal-2027-lite"
  end

  test do
    assert_match "ppwr-seal-2027-lite", shell_output("#{bin}/ppwr-seal-2027-lite --help")
  end
end
