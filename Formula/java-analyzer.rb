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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.33/java-analyzer-macos-aarch64.gz"
      sha256 "bd0dfddc05e4a99a29839f81380a38a0b3f61c87cbb6ddde185088d804510012"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.33/java-analyzer-macos-x86_64.gz"
      sha256 "05104caab309c409d34b18320fc3620dfd3befe818f21bfb5d7017e909dc9c33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.33/java-analyzer-linux-aarch64.gz"
      sha256 "928bd98bf6d698d795df66bc2188c2dc085185e4aae2d2149af0492741c5753d"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.33/java-analyzer-linux-x86_64.gz"
      sha256 "68630780eb825d2f4adbbb0fb46371d6c353228dc8a52da672d1bea1cb6b5c15"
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
