#!/bin/sh
# Writes Formula/kroak.rb for the newest kroak release, pre-releases included.
set -eu
cd "$(dirname "$0")"
repo=Brayantcw/kroak
tag=${1:-$(gh api "repos/$repo/releases?per_page=1" --jq '.[0].tag_name')}
base=https://github.com/$repo/releases/download/$tag
sums=$(curl -fsSL "$base/SHA256SUMS")
sum() {
  s=$(printf '%s\n' "$sums" | awk -v f="kroak-$1.tar.gz" '$2 == f { print $1 }')
  [ ${#s} = 64 ] || { echo "no checksum for $1" >&2; exit 1; }
  printf %s "$s"
}
mac_arm=$(sum aarch64-apple-darwin)
mac_intel=$(sum x86_64-apple-darwin)
linux_arm=$(sum aarch64-unknown-linux-gnu)
linux_intel=$(sum x86_64-unknown-linux-gnu)
cat > Formula/kroak.rb <<EOF
class Kroak < Formula
  desc "Fast terminal UI for Kubernetes, built for big clusters"
  homepage "https://github.com/$repo"
  version "${tag#v}"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "$base/kroak-aarch64-apple-darwin.tar.gz"
      sha256 "$mac_arm"
    end
    on_intel do
      url "$base/kroak-x86_64-apple-darwin.tar.gz"
      sha256 "$mac_intel"
    end
  end

  on_linux do
    on_arm do
      url "$base/kroak-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "$linux_arm"
    end
    on_intel do
      url "$base/kroak-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "$linux_intel"
    end
  end

  def install
    bin.install "kroak"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kroak --version")
  end
end
EOF
