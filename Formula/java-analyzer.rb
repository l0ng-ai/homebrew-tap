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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.30/java-analyzer-macos-aarch64.gz"
      sha256 "02dfbafff360a73b2bda85eed9ca1badee98e92f24f71a46bddb3de9d6a07531"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.30/java-analyzer-macos-x86_64.gz"
      sha256 "17ad3aa08e9d2512db1e9b8183cf64f5aaafa7d63dab65d8b50699179b65e28a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.30/java-analyzer-linux-aarch64.gz"
      sha256 "2ab5fbcd0ae3b50a78b63b9cf4a68028ca687adf12785906a5c8906a0468e524"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.30/java-analyzer-linux-x86_64.gz"
      sha256 "88b7f2a2e27b05f8aff8a056a0b62effd8ef0b9165e969c66b843b7d1710de92"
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
