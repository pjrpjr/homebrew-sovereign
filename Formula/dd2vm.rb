class Dd2vm < Formula
  desc "Datadog-to-VictoriaMetrics AST compiler and non-blocking shadow stack CLI"
  homepage "https://pjrpjr.github.io/dd2vm/"
  url "https://github.com/pjrpjr/dd2vm/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "cbf79912b70f218fca28e8587fc1a2311525e5a15dc080173d3112884665454d"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "dd2vm.py"
    pkgshare.install "examples"
    (bin/"dd2vm").write <<~EOS
      #!/bin/sh
      exec "#{Formula["python@3.12"].opt_bin}/python3" "#{libexec}/dd2vm.py" "$@"
    EOS
    chmod 0755, bin/"dd2vm"
  end

  test do
    out = shell_output("#{bin}/dd2vm translate --monitors #{pkgshare}/examples/sample_datadog_monitors.json --out-dir #{testpath}/out")
    assert_match "\"mapped_monitors\": 5", out
    assert_path_exists testpath/"out/vmalert_rules.yml"
  end
end
