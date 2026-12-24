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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.34/java-analyzer-macos-aarch64.gz"
      sha256 "46a79ba41b27b036540c8fde68aee1760784d0a790ce13d4f1e2f987757ff127"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.34/java-analyzer-macos-x86_64.gz"
      sha256 "e9374a99f69bd63678db1c9f38eeec9a6e8562cd1119a0966c0cf6fb0d763fd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.34/java-analyzer-linux-aarch64.gz"
      sha256 "37c1b7f8cd07ef8fa233740ff04ec3dbedbe12b7cdedbd40d69afda6bab41411"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.34/java-analyzer-linux-x86_64.gz"
      sha256 "11e8cd8494c84297ace5f097d516959382bc393f0c126e70da7e09b15b0b51c0"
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
