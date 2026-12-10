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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.24/java-analyzer-macos-aarch64.gz"
      sha256 "b42daf0aad87444b178b87201364ad6dffee7e2ebd1254630926ee33403b597e"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.24/java-analyzer-macos-x86_64.gz"
      sha256 "0f1a11609ee42514b1cb4f80df6ae27b902007cfe545ea6bad5ae0b7348bc512"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.24/java-analyzer-linux-aarch64.gz"
      sha256 "f09757e3d8706417f59f84cad8eda121344867afd59b09f8672688ced747afc7"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.24/java-analyzer-linux-x86_64.gz"
      sha256 "3a0b9d6e2877247b9b98f0cde02e1d3ea5b2d26bd55dbc7c60fc6bfb4bec3a33"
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
