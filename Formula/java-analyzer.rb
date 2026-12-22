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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.32/java-analyzer-macos-aarch64.gz"
      sha256 "64f4052f03ff76d4c9847b94bbe7c0394bba9cf3131345e5994158ff6909fd60"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.32/java-analyzer-macos-x86_64.gz"
      sha256 "43b8d957ecac8f37d30464524aae75c63c0a96667eb0bf3263e1413a78ea85cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.32/java-analyzer-linux-aarch64.gz"
      sha256 "00af98556ee9459a2eab4dd3fde52aad4fd466bfd51bf5a27e651a351c927f8f"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.32/java-analyzer-linux-x86_64.gz"
      sha256 "ac45cd7afa843999243eb260f3cff0fd83cdbe94a911b4e6f603cf1a3634ab40"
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
