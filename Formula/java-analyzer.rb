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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.38/java-analyzer-macos-aarch64.gz"
      sha256 "425002d7a464feb36efd6050fe335369d8b4bee5044754527927022c2034748b"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.38/java-analyzer-macos-x86_64.gz"
      sha256 "ea5df4d282b80a6bc3be6c43ef6dd86111b6d310c0ba65258b87e5fca2f5460b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.38/java-analyzer-linux-aarch64.gz"
      sha256 "5b9a8eb8c8ad63fb079ba300c514123fc9cc0c3da03bdee78814e7d2117e4933"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.38/java-analyzer-linux-x86_64.gz"
      sha256 "41fdf56af68e7f4f4585efb9ff5e6d903fd4200a7e95a6148adc8727d46ba807"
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
