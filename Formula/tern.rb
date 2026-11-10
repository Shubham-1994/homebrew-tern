class Tern < Formula
  desc "Lightweight terminal-first IDE for running coding agents in parallel"
  homepage "https://github.com/Shubham-1994/homebrew-tern"
  version "0.7.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Shubham-1994/homebrew-tern/releases/download/v0.7.9/tern-darwin-arm64"
      sha256 "0b68956400fc80d0fe56f54c9934b832b1bc8f8f77e04f07be89d4e565d9c161"
    end
    on_intel do
      url "https://github.com/Shubham-1994/homebrew-tern/releases/download/v0.7.9/tern-darwin-amd64"
      sha256 "6275466cc42dcaf8f71ff180462b0fe94c05ebcb00dd868a8413094980bb0052"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shubham-1994/homebrew-tern/releases/download/v0.7.9/tern-linux-arm64"
      sha256 "6e4968cf811fe62fcd820c1b36f64513ea9e4bf4ef3bd5b55163346f317618ac"
    end
    on_intel do
      url "https://github.com/Shubham-1994/homebrew-tern/releases/download/v0.7.9/tern-linux-amd64"
      sha256 "3c2b7544e0df7ecb17573e23210a564c77af79afd487695bd741640b0114c0cc"
    end
  end

  def install
    bin.install Dir["tern-*"].first => "tern"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tern version")
  end
end
