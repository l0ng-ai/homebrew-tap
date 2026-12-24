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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.35/java-analyzer-macos-aarch64.gz"
      sha256 "cc0d9edb972796f22b1ab19fbe0b8de5bc3cc0491793a9e313d5bec0f7a067bc"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.35/java-analyzer-macos-x86_64.gz"
      sha256 "e9f7bdf4812f1627259c7424f063a9d8bf395ceb5eb55af8efdde86b1b8460e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.35/java-analyzer-linux-aarch64.gz"
      sha256 "ab32410e68536ea98df66fe750f865782a42e4ce3ef2618f00b8e8eb4cc7678d"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.35/java-analyzer-linux-x86_64.gz"
      sha256 "de6449f07626c6c7a39cd7d471ec6274f177c422fd61e7100b19748b4a084a59"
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
