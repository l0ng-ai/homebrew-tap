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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.18/java-analyzer-macos-aarch64.gz"
      sha256 "4bf17ac3e0fb5bf4195994828cf9371b946f770c0a12f0b3e1b87ab946a6887b"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.18/java-analyzer-macos-x86_64.gz"
      sha256 "a3ef2a6408a3c54bedb6cbd68c587ed75b959affdad6e522095db36866b0bd9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.18/java-analyzer-linux-aarch64.gz"
      sha256 "f5ed64531618ed4067c32359d196d055dadb0a5467dfe30fec850cb9a5319252"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.18/java-analyzer-linux-x86_64.gz"
      sha256 "ef73a1de5be4710caa57cf58b12638a9bead1c00ee90778e073c5ffc38153736"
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
