class Tern < Formula
  desc "Lightweight terminal-first IDE for running coding agents in parallel"
  homepage "https://github.com/Shubham-1994/homebrew-tern"
  version "0.7.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Shubham-1994/homebrew-tern/releases/download/v0.7.8/tern-darwin-arm64"
      sha256 "3602757fe5c301c43b5f2f99f67d5cbd74b4dd0d727427654a3f336204694acf"
    end
    on_intel do
      url "https://github.com/Shubham-1994/homebrew-tern/releases/download/v0.7.8/tern-darwin-amd64"
      sha256 "f2df31c19ddc96850c117bd8381df8887ba83f4704b4d322b51e426376083f09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Shubham-1994/homebrew-tern/releases/download/v0.7.8/tern-linux-arm64"
      sha256 "e88fbf25da97065c8e8f10790d9ec9e536a2961265eb5c0881824f545b91ad07"
    end
    on_intel do
      url "https://github.com/Shubham-1994/homebrew-tern/releases/download/v0.7.8/tern-linux-amd64"
      sha256 "f6693023a572720d6e1f71f8353c72b55a3ff91b06b1fe0285038e05b6c1bbec"
    end
  end

  def install
    bin.install Dir["tern-*"].first => "tern"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tern version")
  end
end
