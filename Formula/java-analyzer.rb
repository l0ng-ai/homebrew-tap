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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.22/java-analyzer-macos-aarch64.gz"
      sha256 "6bec31280abfc59cf7033c5ee0a5fcb234b556d4b2ed7056c7de7d1258626071"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.22/java-analyzer-macos-x86_64.gz"
      sha256 "358dc7877d0139e008ea2afc9662d488d79061606585a770ea928731501595f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.22/java-analyzer-linux-aarch64.gz"
      sha256 "ef8f3a4be1c0bbe126559fedf7fbbf4a37c8d50b0d26f69a7bfb78daa36a9c7b"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.22/java-analyzer-linux-x86_64.gz"
      sha256 "e361a620135096fab7de0afc6a9df607d4c73cb11c224e6eef51b0738f8f78fd"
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
