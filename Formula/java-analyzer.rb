class JavaAnalyzer < Formula
  desc "Java language server written in Rust"
  homepage "https://github.com/l0ng-ai/java-analyzer"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.21/java-analyzer-macos-aarch64.gz"
      sha256 "73f46cc1e24c23ca00069f4cfde4161cdee602cd4aa6c46cdddea076c306b5d8"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.21/java-analyzer-macos-x86_64.gz"
      sha256 "a32f33dd542a0ce94f1ff2d447192163d72c2935c65ae7710b8858172432f059"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.21/java-analyzer-linux-aarch64.gz"
      sha256 "6135616ad7803a1692b12ddf85ef72866d1de0f2e122d53ae1755555397c95dd"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.21/java-analyzer-linux-x86_64.gz"
      sha256 "444e1448eee654e2e387b99fbef0abb68744d35e2f5997488426e5eb1b2a6c34"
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
