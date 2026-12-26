class Soundbed < Formula
  desc "Procedural ambient, lo-fi, and evolving binaural sound bed generator (CLI + MCP)"
  homepage "https://github.com/shimco/soundbed"
  version "0.1.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shimco/soundbed/releases/download/v0.1.3/soundbed_darwin_arm64.tar.gz"
      sha256 "5df9068cbca56e3eb8993b461f9cbaba3c0cfa916a3fa4045c0acfdc71043148"
    else
      url "https://github.com/shimco/soundbed/releases/download/v0.1.3/soundbed_darwin_amd64.tar.gz"
      sha256 "f99783e085245fb69df5e37ab4fc1979f02e835534f0e11fed624a06f9bac793"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/shimco/soundbed/releases/download/v0.1.3/soundbed_linux_amd64.tar.gz"
      sha256 "2653d2f1723df41a4d336b180502b40be31ddefa1d2644660300d10cd1d18c7b"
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
