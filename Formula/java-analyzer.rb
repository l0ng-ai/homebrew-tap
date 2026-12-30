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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.40/java-analyzer-macos-aarch64.gz"
      sha256 "564ee719d535f38a1ad795949713932f3487c78db23ebcce668d9f326f47e6c0"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.40/java-analyzer-macos-x86_64.gz"
      sha256 "0fe26bc400118375e3ddc23f845cb4fc79d4fc00e0d06a9364f2e91a5c51ce2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.40/java-analyzer-linux-aarch64.gz"
      sha256 "9edf4f26bba90e037f162bb1103d3df768e344ca4394f38d56946da305386a1c"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.40/java-analyzer-linux-x86_64.gz"
      sha256 "2af1822ae8a067faa88e18075aac19c51c398b350b4ad7f537b5e10987450bb8"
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
