# typed: false
# frozen_string_literal: true

class Cloudslash < Formula
  desc "CloudSlash Horizon — local-first infrastructure graph, cloud waste & S.A.U. remediation engine"
  homepage "https://cloudslash.dev"
  version "2.3.7"
  license "AGPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.7/cloudslash_Darwin_x86_64.tar.gz"
      sha256 "e42a0b0890c19996a5f694ad461b5d1ef256530b833676b16914afead9e4d15c"
    end
    on_arm do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.7/cloudslash_Darwin_arm64.tar.gz"
      sha256 "3d522c6868c44e368de92135459c1b9369b3b8b1cf4ee55e174e877191010b99"
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.7/cloudslash_Linux_x86_64.tar.gz"
        sha256 "cdbefa3f53509c7291dde2aec5fcd31ab2a7c255e552c9ec6bfabb0702120d7f"
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.7/cloudslash_Linux_arm64.tar.gz"
        sha256 "00f58747d99a96d9b6617db80365125b2a1ade2a816e0248ba655ca1469e62fd"
      end
    end
  end

  def install
    bin.install "cloudslash"
    bin.install_symlink "cloudslash" => "cs"
  end

  test do
    system "#{bin}/cloudslash", "--version"
    system "#{bin}/cs", "--version"
  end
end
