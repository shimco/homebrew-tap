class Cuefx < Formula
  desc "Procedural, cut-accurate transitions and micro-SFX generator (CLI + MCP)"
  homepage "https://github.com/shimco/cuefx"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shimco/cuefx/releases/download/v0.1.1/cuefx_darwin_arm64.tar.gz"
      sha256 "03fa4d43ab725b82cda6e918293c13f357c3e7037e03c9f1a4136024bbb0a2c6"
    else
      url "https://github.com/shimco/cuefx/releases/download/v0.1.1/cuefx_darwin_amd64.tar.gz"
      sha256 "f50cc3683cf41da8961af32ac340f3444ee9d888c173c823b7754b898300bf31"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/shimco/cuefx/releases/download/v0.1.1/cuefx_linux_amd64.tar.gz"
      sha256 "f8482251ace5e4cc2519a4288547fede7534e37b6b5214f3b9d2b843f30e2cb6"
    end
  end

  def install
    bin.install "cuefx"
    pkgshare.install "presets"
  end

  test do
    system "#{bin}/cuefx", "--version"
    assert_match "Whip Whoosh", shell_output("#{bin}/cuefx preset list #{pkgshare}/presets")
  end
end
