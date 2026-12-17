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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.29/java-analyzer-macos-aarch64.gz"
      sha256 "346f9cbd6496e9747374a9e8a97dec939b5fd71b5dd50ecd8dfcd6a151497de4"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.29/java-analyzer-macos-x86_64.gz"
      sha256 "a2d0856337d336375101a26b4f00ef425e660180aef94328f73572c3ae393d12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.29/java-analyzer-linux-aarch64.gz"
      sha256 "624f98b50da9f1d29ed3db550a1d23ec2221c58f5255f6d50481137d80ffe14c"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.29/java-analyzer-linux-x86_64.gz"
      sha256 "29c5281127d4399162b0da801b3f8bb039e598360a2ead6014570f385c067188"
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
