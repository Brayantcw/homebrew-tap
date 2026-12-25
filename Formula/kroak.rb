class Kroak < Formula
  desc "Fast terminal UI for Kubernetes, built for big clusters"
  homepage "https://github.com/Brayantcw/kroak"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.0.0/kroak-aarch64-apple-darwin.tar.gz"
      sha256 "9b0216bc94e4dd6b684c75835c478eb18cf3bbfaed52ec41e672c9af31c11f3f"
    end
    on_intel do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.0.0/kroak-x86_64-apple-darwin.tar.gz"
      sha256 "47069f9c364d2bcb5afd002db084a37bb6fee1aef68d109383b7d57d97e6e0b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.0.0/kroak-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "05460fbc40ad35532dc867470ce43e6d593986b9004e78bcd9a848995d21f424"
    end
    on_intel do
      url "https://github.com/Brayantcw/kroak/releases/download/v1.0.0/kroak-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a1f96a96ce76e3474790ba92736b8b2f6729b9a830a5b860dca9f5b1d2da24e1"
    end
  end

  def install
    bin.install "kroak"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kroak --version")
  end
end
