# typed: false
# frozen_string_literal: true

class Cloudslash < Formula
  desc "CloudSlash Horizon — local-first infrastructure graph, cloud waste & S.A.U. remediation engine"
  homepage "https://cloudslash.dev"
  version "2.3.9"
  license "AGPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.9/cloudslash_Darwin_x86_64.tar.gz"
      sha256 "90f5f1ed61fc8d125e9495a2afe034c33417aad92db21a88743f10d9fa6f7626"
    end
    on_arm do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.9/cloudslash_Darwin_arm64.tar.gz"
      sha256 "df5275c36c624cb357c5767bf05f3580c411e8f3cedfbe43721a0d124dcdb5a2"
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.9/cloudslash_Linux_x86_64.tar.gz"
        sha256 "0c35f3892b52fe9aebd64de332f4e9583306b19157e6f7039336922537558b8a"
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.9/cloudslash_Linux_arm64.tar.gz"
        sha256 "8ce8201f983f5d00e0cbe58965fdfe6cc10417d12f7b94969c3096832e62ad8c"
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
