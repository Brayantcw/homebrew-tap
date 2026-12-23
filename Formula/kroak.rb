class Kroak < Formula
  desc "Fast terminal UI for Kubernetes, built for big clusters"
  homepage "https://github.com/Brayantcw/kroak"
  version "0.1.0-alpha.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Brayantcw/kroak/releases/download/v0.1.0-alpha.4/kroak-aarch64-apple-darwin.tar.gz"
      sha256 "c9cac7542bc75019f089c1c9be146c9598bda4e12ff86977e9036689b9a11921"
    end
    on_intel do
      url "https://github.com/Brayantcw/kroak/releases/download/v0.1.0-alpha.4/kroak-x86_64-apple-darwin.tar.gz"
      sha256 "f4aa19976e84d4f2d482403fd459ea7bf48b7f5e1c0d2f92033d9aeade2ad30d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Brayantcw/kroak/releases/download/v0.1.0-alpha.4/kroak-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7353d79a1a74af68de993f287dc5f563b08f837bd6228e7d938776c4af2269a5"
    end
    on_intel do
      url "https://github.com/Brayantcw/kroak/releases/download/v0.1.0-alpha.4/kroak-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1148ae073dc0792a2b1ed9cc4014ef0517a0695bc5a4cadcaf71ce39bdf6dde"
    end
  end

  def install
    bin.install "kroak"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kroak --version")
  end
end
