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
      sha256 "60dd22ed40a03d69eac6f88b2d7fcc1dfa5de7dab2854072aa5bab13a4064235"
    end
    on_arm do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.12/cloudslash_Darwin_arm64.tar.gz"
      sha256 "db317541e52f7e76a5b57b8688e3444cf3d9fd0ba334d533942bd69f669dcbab"
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.12/cloudslash_Linux_x86_64.tar.gz"
        sha256 "28c7188a4d9a7f86c3f9cd5c5210d93510bf2ceb1688016cbf3210d6dd102483"
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.12/cloudslash_Linux_arm64.tar.gz"
        sha256 "5de3c2a7d2ddf98a63aa20cad4ba069637d65b9d033b6d5dfe2ccedee203d99e"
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
