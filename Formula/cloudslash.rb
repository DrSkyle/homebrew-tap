# typed: false
# frozen_string_literal: true

class Cloudslash < Formula
  desc "CloudSlash Horizon — local-first infrastructure graph, cloud waste & S.A.U. remediation engine"
  homepage "https://cloudslash.dev"
  version "2.3.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.0/cloudslash_Darwin_x86_64.tar.gz"
      sha256 "c1c96ad3f8e1b915f182fb50d00bcc1a9a376215148cfbcb4fdd64554af74d2b"
    end
    on_arm do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.0/cloudslash_Darwin_arm64.tar.gz"
      sha256 "1f3dbcc53fe9959ea3c799b3be97a383056d53b29cee12fcd52dc6d3928ea124"
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.0/cloudslash_Linux_x86_64.tar.gz"
        sha256 "50d331184619f12b64f96e1e14c58e41f31e934e55ae308e524bb88c3cda820d"
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.0/cloudslash_Linux_arm64.tar.gz"
        sha256 "27e4aa3af7cb01170de4f02cb1b22ea63ff241e9bedd8f370c594068db72a20f"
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
