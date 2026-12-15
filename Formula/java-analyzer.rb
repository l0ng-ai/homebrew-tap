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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.27/java-analyzer-macos-aarch64.gz"
      sha256 "50cbe0c4982af4c05f434927e1ac3eb5c82dbd5ba3331b4ca82a06e721d1dbe7"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.27/java-analyzer-macos-x86_64.gz"
      sha256 "f281204ba2e68788625ac38fcea0dd79b2922df9a16398cd9cc8923ac0c58fe8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.27/java-analyzer-linux-aarch64.gz"
      sha256 "83c2eefce12d306a85d073fa129675f5a11491f5e7f13857f6b17bbdd3c6cff6"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.27/java-analyzer-linux-x86_64.gz"
      sha256 "0148f3be17b792683a3982b8a7f1f22b98b7dcafd73f25d0b661a9d7b807fe75"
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
