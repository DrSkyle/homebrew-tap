# typed: false
# frozen_string_literal: true

class Cloudslash < Formula
  desc "CloudSlash Horizon — local-first infrastructure graph, cloud waste & S.A.U. remediation engine"
  homepage "https://cloudslash.dev"
  version "2.3.5"
  license "AGPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.5/cloudslash_Darwin_x86_64.tar.gz"
      sha256 "b3ea4d85cb92175ceb7a34e33e3871a9491370ea13af8e0477c8a2ed61bdf39b"
    end
    on_arm do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.5/cloudslash_Darwin_arm64.tar.gz"
      sha256 "8f639822b57fd43d52f3d8926d9ed694afbe0c2d28e927b7ac2152410970e545"
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.5/cloudslash_Linux_x86_64.tar.gz"
        sha256 "0cc80259a57446627bc2b80fa6bd8ff28772cfe6721d254e98594d3532661851"
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.5/cloudslash_Linux_arm64.tar.gz"
        sha256 "ed94362375054b476280983c56c0fb7f2522a9edb15f146e56137d0c76c98e76"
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
