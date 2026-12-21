class Adbtop < Formula
  desc "Live performance for Android apps over adb, in your terminal and your CI"
  homepage "https://github.com/aabolfazl/adbtop"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aabolfazl/adbtop/releases/download/v0.3.0/adbtop-aarch64-apple-darwin.tar.gz"
      sha256 "c014a3e6d32e1317c92ced969f6e52541e9d5dacc8f68ecb29698fe5b4578dfd"
    end
    on_intel do
      url "https://github.com/aabolfazl/adbtop/releases/download/v0.3.0/adbtop-x86_64-apple-darwin.tar.gz"
      sha256 "d30ae2919463e948e2df02496da19189a11ae9f6380de2efa3a714c2cbd61b94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aabolfazl/adbtop/releases/download/v0.3.0/adbtop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dea81cf8015aca53cb2ea62d0894b0ca529cd1c9bd33b410fc68800192ef977d"
    end
    on_intel do
      url "https://github.com/aabolfazl/adbtop/releases/download/v0.3.0/adbtop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "494f8dd0317f470ed77b8a61d770bd25c7e450143c7e1d0b33bf6ab015c4380e"
    end
  end

  def install
    bin.install "adbtop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adbtop --version")
  end
end
