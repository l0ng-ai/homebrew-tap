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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.25/java-analyzer-macos-aarch64.gz"
      sha256 "56ec71c300ca970bbf95a570ddc4b3cab4ab06f156fe9670847b95c76e62f187"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.25/java-analyzer-macos-x86_64.gz"
      sha256 "b02a645f87501ee836702b152f5fee3caf189979eb635bd2edc6122634fce465"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.25/java-analyzer-linux-aarch64.gz"
      sha256 "69cec8aeaecbb26993e7a198c489a1c2dd66320c6b8dd88b47d939dedc9a10ec"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.25/java-analyzer-linux-x86_64.gz"
      sha256 "acbfeeaf81d1f12f8288b1b94cb52dfd91634395cf7d6934d17cbbd817cda91f"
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
