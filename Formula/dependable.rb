class Dependable < Formula
  desc "Check dependencies for updates and known vulnerabilities"
  homepage "https://github.com/getkono/dependable"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/getkono/dependable/releases/download/v#{version}/dependable-aarch64-apple-darwin.tar.gz"
      sha256 "9443a1922fc597ac9fbda08050fbc5ffae63a87f43901aee9f639edb955f6572"
    end
    on_intel do
      url "https://github.com/getkono/dependable/releases/download/v#{version}/dependable-x86_64-apple-darwin.tar.gz"
      sha256 "51b1fdb894c32227f75558da7f69d65168d5da5d4995751f84129a4371563cfa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getkono/dependable/releases/download/v#{version}/dependable-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1783f507831704782d0cb28439adc5dde34008e844a255a94e5be987b1be215d"
    end
    on_intel do
      url "https://github.com/getkono/dependable/releases/download/v#{version}/dependable-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b32742d09034c7c61c43d2ffe8b13228b69e95f10334dd5e7d347c59eb775278"
    end
  end

  def install
    bin.install "dependable"
  end

  test do
    assert_match "dependable #{version}", shell_output("#{bin}/dependable --version")
  end
end
