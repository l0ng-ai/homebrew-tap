class JavaAnalyzer < Formula
  desc "Java language server written in Rust"
  homepage "https://github.com/l0ng-ai/java-analyzer"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.37/java-analyzer-macos-aarch64.gz"
      sha256 "4e98adfc33eee712cba1fdeff66249b340778d7d59caa5f12789230f6c435181"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.37/java-analyzer-macos-x86_64.gz"
      sha256 "e2a0e5b359e581df35ae6fe70c4e3dcec4791e436ba957a01990a086179b7b15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.37/java-analyzer-linux-aarch64.gz"
      sha256 "4cc255e6787b6bbd91203c7bc4fd9db13deea1744269a3528e1bedf778507dc3"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.37/java-analyzer-linux-x86_64.gz"
      sha256 "1d0e1439a2af459a278b9885d82ec0b34d98633d713c094e7c9b2e8023d19fd3"
    end
  end

  def install
    bin.install "java-analyzer"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/java-analyzer --version")
    (testpath/"Main.java").write("class Main {}\n")
    system bin/"java-analyzer", "parse", testpath/"Main.java"
  end
end
