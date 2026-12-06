class GpuCarfaxLite < Formula
  desc "H100/A100/H200 secondary-market GPU escrow grader and lemon detector"
  homepage "https://pjrpjr.github.io/gpu-carfax-lite/"
  url "https://github.com/pjrpjr/gpu-carfax-lite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "bafa412db11646c7ef0c121fb01fc4bc2980ec6b32a6df20b499618052f304b3"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "gpu_carfax_lite.py"
    pkgshare.install "examples"
    (bin/"gpu-carfax-lite").write <<~EOS
      #!/bin/sh
      exec "#{Formula["python@3.12"].opt_bin}/python3" "#{libexec}/gpu_carfax_lite.py" "$@"
    EOS
    chmod 0755, bin/"gpu-carfax-lite"
  end

  test do
    out = shell_output("#{bin}/gpu-carfax-lite --input #{pkgshare}/examples/hgx_h100_mint_a_plus.json --format json")
    assert_match "\"grade\": \"A+\"", out
    assert_match "\"escrow_action\": \"RELEASE\"", out
  end
end
