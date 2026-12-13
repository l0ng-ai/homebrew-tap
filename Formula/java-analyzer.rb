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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.26/java-analyzer-macos-aarch64.gz"
      sha256 "d3a751385241de6423c0fa1a495218fb2cc4dc34c62cbd02ac5251b116653884"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.26/java-analyzer-macos-x86_64.gz"
      sha256 "90b3632d040b47217b7e5e68669c3744ceb9e48862bdb2bfa7965f031f9c911c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.26/java-analyzer-linux-aarch64.gz"
      sha256 "fed2473bb422d2366af6346998ce271460acb00f790eef4d24a924177d79cc2c"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.26/java-analyzer-linux-x86_64.gz"
      sha256 "d57d0ecb1a15d09934836aef778f5be2a436305616faa377c91660b24a37422a"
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
