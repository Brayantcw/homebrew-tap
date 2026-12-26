class Kroak < Formula
  desc "Fast terminal UI for Kubernetes, built for big clusters"
  homepage "https://github.com/Brayantcw/kroak"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.1.0/kroak-aarch64-apple-darwin.tar.gz"
      sha256 "aa9cc33c731d925e41ab00f5a453a4568ad81b0ab43162d5110aa85926c6bdd8"
    end
    on_intel do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.1.0/kroak-x86_64-apple-darwin.tar.gz"
      sha256 "cd159dc05516b2faf8554bd53cd9886443764719719e0e032c7a9c88101bb1be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.1.0/kroak-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "43589a90c02f15d7e2accb12ed75bd2e59212214279e797a21f498e0db83e798"
    end
    on_intel do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.1.0/kroak-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c152e27a85ef155efa22724fdfd254970ac2b58633d8e786a046e96b71ea51ed"
    end
  end

  def install
    bin.install "kroak"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kroak --version")
  end
end
