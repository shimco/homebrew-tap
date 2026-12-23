class Soundbed < Formula
  desc "Procedural ambient, lo-fi, and evolving binaural sound bed generator (CLI + MCP)"
  homepage "https://github.com/shimco/soundbed"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shimco/soundbed/releases/download/v0.1.2/soundbed_darwin_arm64.tar.gz"
      sha256 "be0aae254d01641516fd0fc8df14097ad94bae610a43448d666b32b383ab6778"
    else
      url "https://github.com/shimco/soundbed/releases/download/v0.1.2/soundbed_darwin_amd64.tar.gz"
      sha256 "73ca73babf78a874b5b23bfabd4a45cbd16a416ef4b505899be30534e9ce0f34"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/shimco/soundbed/releases/download/v0.1.2/soundbed_linux_amd64.tar.gz"
      sha256 "b858c78cdce9a422f4a7e87805ccd5d58eb2d54a04a28476f7106a67c463c399"
    end
  end

  def install
    bin.install "soundbed"
    pkgshare.install "presets"
  end

  test do
    system "#{bin}/soundbed", "--version"
    assert_match "Rain on Glass", shell_output("#{bin}/soundbed preset list")
  end
end
