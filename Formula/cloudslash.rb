# typed: false
# frozen_string_literal: true

class Cloudslash < Formula
  desc "CloudSlash Horizon — local-first infrastructure graph, cloud waste & S.A.U. remediation engine"
  homepage "https://cloudslash.dev"
  version "2.3.4"
  license "AGPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.4/cloudslash_Darwin_x86_64.tar.gz"
      sha256 "46a0c5d8966c6c741636197c58656b08a55aa56cbbb4db848fed8f01878497ae"
    end
    on_arm do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.4/cloudslash_Darwin_arm64.tar.gz"
      sha256 "f714b81ceda6b46142a1e02d100f91a3813295d02dcb28c11269f0fe33ce9f8b"
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.4/cloudslash_Linux_x86_64.tar.gz"
        sha256 "54aba15f3984a23544b66d77cfd5fafc00c7f74461ddf6b76e1fc9818aa749ae"
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.4/cloudslash_Linux_arm64.tar.gz"
        sha256 "004caff5b5f40cd841d340c26c78a83e291012396b3404e510816d98589e1d51"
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
