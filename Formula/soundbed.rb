class Soundbed < Formula
  desc "Procedural ambient, lo-fi, and evolving binaural sound bed generator (CLI + MCP)"
  homepage "https://github.com/shimco/soundbed"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shimco/soundbed/releases/download/v0.1.1/soundbed_darwin_arm64.tar.gz"
      sha256 "0abe96f19b566f31b3adb8386eda6e1a2fc392705912991342c74cdb687e4d45"
    else
      url "https://github.com/shimco/soundbed/releases/download/v0.1.1/soundbed_darwin_amd64.tar.gz"
      sha256 "5fd048e02d8115e8d4f392b8920a9693527adac6e79913c86953a7ed043ea1dc"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/shimco/soundbed/releases/download/v0.1.1/soundbed_linux_amd64.tar.gz"
      sha256 "c47b2cc17d89c03f8eed0f5f18f7fd670a572f368c0c45a2f17b0bfce945b13e"
    end
  end

  def install
    bin.install "soundbed"
    pkgshare.install "presets"
  end

  test do
    system "#{bin}/soundbed", "--version"
    assert_match "Rain on Glass", shell_output("#{bin}/soundbed preset list #{pkgshare}/presets")
  end
end
