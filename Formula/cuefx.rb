class Cuefx < Formula
  desc "Procedural, cut-accurate transitions, micro-SFX, and audio transform CLI + MCP"
  homepage "https://github.com/shimco/cuefx"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shimco/cuefx/releases/download/v0.2.0/cuefx_darwin_arm64.tar.gz"
      sha256 "d3c379fab7d760651f6bd7e49b793436a8f936358d3ffea83311c1fcc663acfc"
    else
      url "https://github.com/shimco/cuefx/releases/download/v0.2.0/cuefx_darwin_amd64.tar.gz"
      sha256 "29f9b7b6e5e1e693162c3b398ecff19be243bd34af1daf9d027f1d924647e6d5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/shimco/cuefx/releases/download/v0.2.0/cuefx_linux_amd64.tar.gz"
      sha256 "1d0b1ee25af9b9c3a6161a490ded9050b669d5238b39a99be61dc625245c4a7a"
    end
  end

  def install
    bin.install "cuefx"
    pkgshare.install "presets"
  end

  test do
    system "#{bin}/cuefx", "--version"
    assert_match "Whip Whoosh", shell_output("#{bin}/cuefx preset list")
  end
end
