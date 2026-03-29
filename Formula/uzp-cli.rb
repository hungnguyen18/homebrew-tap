class UzpCli < Formula
  desc "Secure CLI tool for managing secrets locally with AES-256-GCM encryption"
  homepage "https://github.com/hungnguyen18/uzp-cli"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hungnguyen18/uzp-cli/releases/download/v#{version}/uzp-darwin-arm64"
      sha256 "17dba8cb5e8b4fdd4b75e77a833b2e59794a63a5484b80031e720793b0e036b7"
    end
    on_intel do
      url "https://github.com/hungnguyen18/uzp-cli/releases/download/v#{version}/uzp-darwin-amd64"
      sha256 "3b3580931ade5d3d5c141089335ecf6e5199d9c4b9279577c4687166ace67cd8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hungnguyen18/uzp-cli/releases/download/v#{version}/uzp-linux-arm64"
      sha256 "5266e9534150087b44f25094383141c933d92b25593ebf0717be29824f3088f8"
    end
    on_intel do
      url "https://github.com/hungnguyen18/uzp-cli/releases/download/v#{version}/uzp-linux-amd64"
      sha256 "f1961ef2209ad42ee3f9aa709ce18449a11bb438b6a9d5e1e3ef2345c08e6e30"
    end
  end

  def install
    binary = Dir["uzp-*"].first
    bin.install binary => "uzp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/uzp -v")
  end
end
