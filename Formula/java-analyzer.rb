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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.31/java-analyzer-macos-aarch64.gz"
      sha256 "f993c0b18a275b97c6914aefbc6db2ec85c7b0f479ea373f5a3357c7edc1c912"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.31/java-analyzer-macos-x86_64.gz"
      sha256 "5784292247f1a0f605d46244b660d1f92d582e7c16717cdde6b5ab810cbe3217"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.31/java-analyzer-linux-aarch64.gz"
      sha256 "b78d24654ae898c3d91b9932b511beae08673ff25e123017421fe547ca811cc4"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.31/java-analyzer-linux-x86_64.gz"
      sha256 "53dce8853192d47d079bbbfec9798d1a0eee859d16f7f45e52af52f4baaeac92"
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
