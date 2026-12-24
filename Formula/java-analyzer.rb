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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.36/java-analyzer-macos-aarch64.gz"
      sha256 "87be949b5fc7ff615a9ee2443dbc8c11255071caeebd14f9b44d5b3220c748c1"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.36/java-analyzer-macos-x86_64.gz"
      sha256 "3c55e181fd1af49e7b327029525a8fd438dae6f49867a026229beff5b17eac13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.36/java-analyzer-linux-aarch64.gz"
      sha256 "0de594d830ea0d686eefc94840eb69fe5a80200a6059c9551f89f34c7aa0323d"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.36/java-analyzer-linux-x86_64.gz"
      sha256 "219506a4f02645d950af03d9a154e4884fc328f79c305e49c32b738f2e7ad7e5"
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
