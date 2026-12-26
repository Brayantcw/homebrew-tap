class Kroak < Formula
  desc "Fast terminal UI for Kubernetes, built for big clusters"
  homepage "https://github.com/Brayantcw/kroak"
  version "1.1.1-rc.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.1.1-rc.1/kroak-aarch64-apple-darwin.tar.gz"
      sha256 "a79972ce0a815d783b303acc2e8f47b1a937059fe8ce0caad60cceea5269e56c"
    end
    on_intel do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.1.1-rc.1/kroak-x86_64-apple-darwin.tar.gz"
      sha256 "7333a16469854cfe08f4bac9f0ca89b55f1c8745e303cd4b6f9b26185c32ae53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.1.1-rc.1/kroak-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "02b63edcfeb76741f3d67c2fa0ff97b56f22af12e9e42095460a2380224ed00e"
    end
    on_intel do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.1.1-rc.1/kroak-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c1b3322d3cb033e8a0adab27de818962cf981565cd649a627ca2518d665bd06"
    end
  end

  def install
    bin.install "kroak"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kroak --version")
  end
end
