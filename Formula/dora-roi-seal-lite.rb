class DoraRoiSealLite < Formula
  desc "EU DORA (EU) 2022/2554 & ITS 2024/2956 RoI & ISO 17442 Mod-97 LEI Ed25519 sealer"
  homepage "https://pjrpjr.github.io/dora-roi-seal-lite/"
  url "https://github.com/pjrpjr/dora-roi-seal-lite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "745908b1955bfb828ff9238fb2f2aacf6af708bc137456148592761d59b1cb89"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    (bin/"dora-roi-seal").write <<~EOS
      #!/bin/bash
      export PYTHONPATH="#{libexec}"
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" -m adapters.eu_dora_ict_roi.dora_roi_seal "$@"
    EOS
    chmod 0755, bin/"dora-roi-seal"
  end

  test do
    system "#{bin}/dora-roi-seal", "--help"
  end
end
