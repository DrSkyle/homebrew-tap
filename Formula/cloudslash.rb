# typed: false
# frozen_string_literal: true

class Cloudslash < Formula
  desc "CloudSlash Horizon — local-first infrastructure graph, cloud waste & S.A.U. remediation engine"
  homepage "https://cloudslash.dev"
  version "2.3.11"
  license "AGPL-3.0-or-later"

  on_macos do
    on_intel do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.11/cloudslash_Darwin_x86_64.tar.gz"
      sha256 "88f570a0855f2dec826fd18eff501e2d27b75806762b261a05b2ac8c72f47016"
    end
    on_arm do
      url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.11/cloudslash_Darwin_arm64.tar.gz"
      sha256 "5fe51774b1d6bd41d32645ed75aeeea748b3213353682de7082d20527373dc93"
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.11/cloudslash_Linux_x86_64.tar.gz"
        sha256 "7c34b0d055710f3a463bcd1ca62a236d4f8b386740dfe07e8c11775f283ab11a"
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/wearedevilabs/CloudSlash-Core/releases/download/v2.3.11/cloudslash_Linux_arm64.tar.gz"
        sha256 "8ea1405ad42e3e2daca201c2129698319bb0aed97b171fd442ceaa6a917336a6"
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
