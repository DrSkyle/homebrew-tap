# typed: false
# frozen_string_literal: true

class Cloudslash < Formula
  desc "CloudSlash Horizon — local-first infrastructure graph, cloud waste & S.A.U. remediation engine"
  homepage "https://cloudslash.dev"
  version "2.3.6"
  license "AGPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.6/cloudslash_Darwin_x86_64.tar.gz"
      sha256 "1fea4f7f94cf7893cf6331baf2e489290c40d230eecebc78659979ab3dbf4b11"
    end
    on_arm do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.6/cloudslash_Darwin_arm64.tar.gz"
      sha256 "579b0ade5d0e8523f3808ec4a4086bb34883da03c8950612d2fee39515d5c8af"
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.6/cloudslash_Linux_x86_64.tar.gz"
        sha256 "13f44624276ea06398b2e5b5f2e3aebc2742f21faa5c1c040034cc2f27cb1f3a"
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.6/cloudslash_Linux_arm64.tar.gz"
        sha256 "bebb4f6cfd106b1b685021bd0af04bc183c2aff8d53cdfcd90060c7ec9b0a9ce"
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
