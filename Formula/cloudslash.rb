# typed: false
# frozen_string_literal: true

class Cloudslash < Formula
  desc "CloudSlash Horizon — local-first infrastructure graph, cloud waste & S.A.U. remediation engine"
  homepage "https://cloudslash.dev"
  version "2.3.3"
  license "AGPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.3/cloudslash_Darwin_x86_64.tar.gz"
      sha256 "0efea426e68a84a1a4e55aa439380dc67a4466c2971f274cef1c220f4f4184ea"
    end
    on_arm do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.3/cloudslash_Darwin_arm64.tar.gz"
      sha256 "13f1af40ba7a565e78fccfc57d605d3f5f772e5a491dc2934cd59313844bf0dd"
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.3/cloudslash_Linux_x86_64.tar.gz"
        sha256 "8625c1982ff29cefff55c9379d1a25fc47cd9f46285e05aac10213d6a3512067"
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.3/cloudslash_Linux_arm64.tar.gz"
        sha256 "6f96986584f7d229ea349e164c9419d6a472157c026ae0d413a43fa4baa8b41b"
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
