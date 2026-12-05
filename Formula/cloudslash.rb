# typed: false
# frozen_string_literal: true

class Cloudslash < Formula
  desc "CloudSlash Horizon — local-first infrastructure graph, cloud waste & S.A.U. remediation engine"
  homepage "https://cloudslash.dev"
  version "2.3.8"
  license "AGPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.8/cloudslash_Darwin_x86_64.tar.gz"
      sha256 "e0aa0172226184524146c4ef28cf5a62abe2c0ea8a8ea8f2359f95dffdaf4867"
    end
    on_arm do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.8/cloudslash_Darwin_arm64.tar.gz"
      sha256 "134a82135c6f2c152365aade876132ae544471f306f2be9e0f6c9c894165d1c2"
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.8/cloudslash_Linux_x86_64.tar.gz"
        sha256 "015bbf5426f2ca848ee84e54ade2d60a725f34b93352335654d06920b6bd8e21"
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.8/cloudslash_Linux_arm64.tar.gz"
        sha256 "dacd563e2180d9b0259580b2bbab8b607c9122f6ea2fd64386cf191531014e32"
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
