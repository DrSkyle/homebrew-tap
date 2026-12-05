# typed: false
# frozen_string_literal: true

class Cloudslash < Formula
  desc "CloudSlash Horizon — local-first infrastructure graph, cloud waste & S.A.U. remediation engine"
  homepage "https://cloudslash.dev"
  version "2.3.10"
  license "AGPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.10/cloudslash_Darwin_x86_64.tar.gz"
      sha256 "7cdf0f3b12c1a5c090a9fe9aecb585c5a2ddb95447b91e8a6fa2a944a17f39ce"
    end
    on_arm do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.10/cloudslash_Darwin_arm64.tar.gz"
      sha256 "9675871234d515a4453ca7ace04aa9c53fafc7d03e8a5741ab1a62b529797f57"
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.10/cloudslash_Linux_x86_64.tar.gz"
        sha256 "70545c6744c470e42560535abf0b5dd5c4816f61b63d814e3740f60671df2369"
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.10/cloudslash_Linux_arm64.tar.gz"
        sha256 "3c74d817e79a5033ef5a88d3744f7f1bd5127da795146572a57e52da38ff62fa"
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
