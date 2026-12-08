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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.19/java-analyzer-macos-aarch64.gz"
      sha256 "3ee3e96ed6406eb1df8abd1a1252f8e8361ec44530b87785e01a3bbcc631f617"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.19/java-analyzer-macos-x86_64.gz"
      sha256 "d591ba29af1e0c0f8b32f7511cdd2aa01808a0c6488287e8a7aca045acc52be2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.19/java-analyzer-linux-aarch64.gz"
      sha256 "3efbd2d236243a6dcfb433339f5a5f7c79d259ecd6a081275a46c0fbe3509248"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.19/java-analyzer-linux-x86_64.gz"
      sha256 "e57a120f725f524086c1127c8dfe87d3db8852b8be05c4f240bd7cd6ce8acae0"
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
