# typed: false
# frozen_string_literal: true

class Cloudslash < Formula
  desc "CloudSlash Horizon — local-first infrastructure graph, cloud waste & S.A.U. remediation engine"
  homepage "https://cloudslash.dev"
  version "2.3.2"
  license "AGPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.2/cloudslash_Darwin_x86_64.tar.gz"
      sha256 "1b5901a14bd3dfcebba2e01274b0a205b5bef056608efecd8c773966e293a324"
    end
    on_arm do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.2/cloudslash_Darwin_arm64.tar.gz"
      sha256 "7b2c67a28addcf2f278fa50d5e3417e88b052c8beb1fd6fd5f5f0306ccdc09cc"
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.2/cloudslash_Linux_x86_64.tar.gz"
        sha256 "a8a776bef732b579d93a1161e19b3b3579d3aac469526d12e339a905c0824b9e"
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.2/cloudslash_Linux_arm64.tar.gz"
        sha256 "367c7cb95e5505a39ae6bc476fb2384d2a8514b90f9f8ca5702645829066ed0d"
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
