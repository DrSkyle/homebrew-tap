# typed: false
# frozen_string_literal: true

class Cloudslash < Formula
  desc "CloudSlash Horizon — local-first infrastructure graph, cloud waste & S.A.U. remediation engine"
  homepage "https://cloudslash.dev"
  version "2.3.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.1/cloudslash_Darwin_x86_64.tar.gz"
      sha256 "cd14c5563029e8b02a42196b995c08ce1ddb6d53303391812633ee7af826736e"
    end
    on_arm do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.1/cloudslash_Darwin_arm64.tar.gz"
      sha256 "2a3589dcce42e1d989707b9e02f3f539615cc505cd7678f70e50f4d3f352a3d8"
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.1/cloudslash_Linux_x86_64.tar.gz"
        sha256 "2434dcaf64d8d23fdc0a29f4a08c6cf52acf733ca7619f249668dbad25d82678"
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.1/cloudslash_Linux_arm64.tar.gz"
        sha256 "eef6e3cb8867e3fa901cbcb913c207629f004f110608ff8a478b77736775e9ce"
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
