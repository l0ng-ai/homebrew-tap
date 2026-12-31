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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.41/java-analyzer-macos-aarch64.gz"
      sha256 "1d6cff7e5b48c64a5f6716ad887c4c33814762dc51e6d1cf716a6f2697ce1f70"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.41/java-analyzer-macos-x86_64.gz"
      sha256 "46d058d7aef148dc5feb97f785c82e26a0c2d46940f9dc245ea7b89efb307f17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.41/java-analyzer-linux-aarch64.gz"
      sha256 "c0b6247163b1ad37fbed660a332d83c7286d99633a776a1924f919bfa4f3893d"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.41/java-analyzer-linux-x86_64.gz"
      sha256 "da7b4a78b27777cdf3ff32f0829e3588ab0c94d9838228784f11030999afe488"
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
