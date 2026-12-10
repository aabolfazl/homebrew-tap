class Adbtop < Formula
  desc "Live performance for Android apps over adb, in your terminal and your CI"
  homepage "https://github.com/aabolfazl/adbtop"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aabolfazl/adbtop/releases/download/v0.2.1/adbtop-aarch64-apple-darwin.tar.gz"
      sha256 "908ff7077db71bf92498edcbb75ede4e3f63ae9896ca4d9e66254f7cfd94fd7f"
    end
    on_intel do
      url "https://github.com/aabolfazl/adbtop/releases/download/v0.2.1/adbtop-x86_64-apple-darwin.tar.gz"
      sha256 "434e08708007516b0baaa49a9895dc4c698ba56765bdf340c5f888f156dd8f94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aabolfazl/adbtop/releases/download/v0.2.1/adbtop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2b26c8a678dd79a41c6630672b9d62a97f08788614a0e96733662a5d299a0c66"
    end
    on_intel do
      url "https://github.com/aabolfazl/adbtop/releases/download/v0.2.1/adbtop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c1aceb24756ca7b81f9e31d29a1b494f0e68da6a05a462970bcc9c85886eb27c"
    end
  end

  def install
    bin.install "adbtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adbtop --version")
  end
end
