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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.39/java-analyzer-macos-aarch64.gz"
      sha256 "bf1faec024baff32eb371c8bd1036a674bf7b7c4f62f2a20b959d1264e1f2d20"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.39/java-analyzer-macos-x86_64.gz"
      sha256 "ef2743c0a8e55d9afa5cef01c1d13099dc865b8dfba479a07bccf00d6671d429"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.39/java-analyzer-linux-aarch64.gz"
      sha256 "94758ae50246cb15d1ebd77a4ce907ce598dac1909cee422a8a76b2aaf5e77d2"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.39/java-analyzer-linux-x86_64.gz"
      sha256 "6f42a208b70a938db36ee6bab2d6d3982c49f2616bd87019a8552040e69464a6"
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
