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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.28/java-analyzer-macos-aarch64.gz"
      sha256 "40f04103abfd65b7c2959332c5e735dcacea91487359b62bee4fce2560744709"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.28/java-analyzer-macos-x86_64.gz"
      sha256 "315048375b979aacfe0208eccd4ec9491a857a9d3c495eec7bbdb8d1fdb1bcf4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.28/java-analyzer-linux-aarch64.gz"
      sha256 "e052d246878c9ebf1e1f2f0c27510ca621546c1d7ea8eb6015b73b8dd16543bc"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.28/java-analyzer-linux-x86_64.gz"
      sha256 "a455b720876ffea27bd11ef529920af0c17a893559011b2b176b3acca790bd57"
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
