# typed: false
# frozen_string_literal: true

class Cloudslash < Formula
  desc "CloudSlash Horizon — local-first infrastructure graph, cloud waste & S.A.U. remediation engine"
  homepage "https://cloudslash.dev"
  version "2.3.12"
  license "AGPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.12/cloudslash_Darwin_x86_64.tar.gz"
      sha256 "255665275ba6c6ba33e7c42ebdd5a73d9a5def8ae2c27b0c0f5837c6064eef35"
    end
    on_arm do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.12/cloudslash_Darwin_arm64.tar.gz"
      sha256 "3ad0d062fec7f17a7be1648ef028397d3be98223130bc39fceacfcc381f3dedd"
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.12/cloudslash_Linux_x86_64.tar.gz"
        sha256 "af3164bc657d50ba9214bed0453cbde0f29ca74e32822cc6116c88b3e07cea1e"
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.12/cloudslash_Linux_arm64.tar.gz"
        sha256 "9962682acae3e057b6541f05682b5b36a2e8c7ae9500fa5bcb19ee6ec0b72502"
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
