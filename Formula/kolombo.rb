class Kolombo < Formula
  desc "Terminal UI for exploring a Kubernetes cluster"
  homepage "https://github.com/0x0BSoD/kolombo"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/0x0BSoD/kolombo/releases/download/v1.1.0/kolombo-v1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c67fdb8111f774c715febc0fd1d2a943f65d63c719a2192098fd1ceee06a7d0d"
    end
    on_intel do
      url "https://github.com/0x0BSoD/kolombo/releases/download/v1.1.0/kolombo-v1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "f3cded187b434580e9086d5516564683617299bd11f5072b8aaf418dbf67cd9d"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/0x0BSoD/kolombo/releases/download/v1.1.0/kolombo-v1.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "acc5c9ea66a71cf6f599f0c93e4af6111c2cdd500e657d42b32b96d34a952aad"
    end
  end

  def install
    bin.install "kolombo"
  end

  test do
    assert_match "usage: kolombo", shell_output("#{bin}/kolombo --nope 2>&1", 1)
  end
end
