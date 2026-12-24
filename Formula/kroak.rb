class Kroak < Formula
  desc "Fast terminal UI for Kubernetes, built for big clusters"
  homepage "https://github.com/Brayantcw/kroak"
  version "0.1.0-alpha.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Brayantcw/kroak/releases/download/v0.1.0-alpha.5/kroak-aarch64-apple-darwin.tar.gz"
      sha256 "2f8952f568aeeda92118b477cfc8ee54418e65b2ad93450958a41640b326962c"
    end
    on_intel do
      url "https://github.com/Brayantcw/kroak/releases/download/v0.1.0-alpha.5/kroak-x86_64-apple-darwin.tar.gz"
      sha256 "bf425e115fb1749384551a86d9fa4e552de10b4a92a281fdc40f669a19fe2921"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Brayantcw/kroak/releases/download/v0.1.0-alpha.5/kroak-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "44384ae4d22ae9c4a486d6d62c0fe546cf9e2d0e98acb604d83e10cda781c543"
    end
    on_intel do
      url "https://github.com/Brayantcw/kroak/releases/download/v0.1.0-alpha.5/kroak-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "11d1e240955980f95a3f43b355f726a8f340f22696890a143fd2b8768a718ff0"
    end
  end

  def install
    bin.install "kroak"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kroak --version")
  end
end
