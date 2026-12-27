class Kroak < Formula
  desc "Fast terminal UI for Kubernetes, built for big clusters"
  homepage "https://github.com/Brayantcw/kroak"
  version "1.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.1.1/kroak-aarch64-apple-darwin.tar.gz"
      sha256 "ae0f15a3f324a301c9a872ccd7c10fb7b76276cc730e9fdae343f33fc63b6dab"
    end
    on_intel do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.1.1/kroak-x86_64-apple-darwin.tar.gz"
      sha256 "5ba210a2a90756fb88c5dcf6e6f585d1cf00455dbf27b91ab5b463dfad557bc0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.1.1/kroak-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7fbf3196676fa26760836b445d05a3e0cf596013a0a43e94e70eb7d3e1ea9206"
    end
    on_intel do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.1.1/kroak-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "923fe3bc261d61c0f8b8f6e95fc7733b6099c2a43e5b07d31f508206758ea168"
    end
  end

  def install
    bin.install "kroak"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kroak --version")
  end
end
