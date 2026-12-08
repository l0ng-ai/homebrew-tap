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
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.20/java-analyzer-macos-aarch64.gz"
      sha256 "ce428068a6b1d0408db4f8878cb544e2ab4ca98da6955f347aeb81cc2e6f0416"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.20/java-analyzer-macos-x86_64.gz"
      sha256 "061710aa36b0013f26f81805a63bccb489207cf333ee7053839b0edcbc4dbb2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.20/java-analyzer-linux-aarch64.gz"
      sha256 "aad672eb0da6e26ad58a23c03476b7212ae9de3d964ea7a5b136d6387d350b08"
    end
    on_intel do
      url "https://github.com/l0ng-ai/java-analyzer/releases/download/v0.3.20/java-analyzer-linux-x86_64.gz"
      sha256 "11aea9842ca5340fa73c9f34801c603af39fb0cf7d57a3307b0520e5924c2020"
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
