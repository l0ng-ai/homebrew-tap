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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.23/java-analyzer-macos-aarch64.gz"
      sha256 "62f80c677499946486fd122945cff61c37eb005e5dbcb38dd0efb14a5a69928b"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.23/java-analyzer-macos-x86_64.gz"
      sha256 "1f0c00f921303590e40f0d3bdfb57f9d6d55a96c1c45734c39d0024f58efad70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.23/java-analyzer-linux-aarch64.gz"
      sha256 "4a55154aa098b69efeb063d16e6786a4af628e73431462b3e118fb3a78ff71a3"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.23/java-analyzer-linux-x86_64.gz"
      sha256 "03a2623b2cfaded86560689ecf39ff96e9ec5dd003d0d8fd5b4983dce5003c57"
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
