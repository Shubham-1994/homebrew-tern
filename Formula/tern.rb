class Tern < Formula
  desc "Lightweight terminal-first IDE for running coding agents in parallel"
  homepage "https://github.com/Shubham-1994/homebrew-tern"
  version "0.7.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Shubham-1994/homebrew-tern/releases/download/v0.7.10/tern-darwin-arm64"
      sha256 "b984db277ccf8aba11e151ba3a97907c1e9cf77bff184930a5f7e7ceec07e715"
    end
    on_intel do
      url "https://github.com/Shubham-1994/homebrew-tern/releases/download/v0.7.10/tern-darwin-amd64"
      sha256 "f8b0885a503c7864c057246ef48676213618510d66daa7d0b7d35cc3c770aaa3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shubham-1994/homebrew-tern/releases/download/v0.7.10/tern-linux-arm64"
      sha256 "20373e4150255be485def6b687f1848d78520f48f290f8050cc98cb0c9fe01a1"
    end
    on_intel do
      url "https://github.com/Shubham-1994/homebrew-tern/releases/download/v0.7.10/tern-linux-amd64"
      sha256 "a90ab7274c2c635fa8098ebbaf510a691c748a701cff5859746cfaa1af889705"
    end
  end

  def install
    bin.install Dir["tern-*"].first => "tern"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tern version")
  end
end
