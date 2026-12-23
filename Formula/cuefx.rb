class Cuefx < Formula
  desc "Procedural, cut-accurate transitions and micro-SFX generator (CLI + MCP)"
  homepage "https://github.com/shimco/cuefx"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shimco/cuefx/releases/download/v0.1.2/cuefx_darwin_arm64.tar.gz"
      sha256 "891ee214461fecc7af8836687df3f11075827db8059a18fe90290ceb67b9e6c9"
    else
      url "https://github.com/shimco/cuefx/releases/download/v0.1.2/cuefx_darwin_amd64.tar.gz"
      sha256 "591f7855d54ec223ec37b30cb5f3aa984cdb7629cbf4e8bbd1e78aa90fb15470"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/shimco/cuefx/releases/download/v0.1.2/cuefx_linux_amd64.tar.gz"
      sha256 "48c41a5d30c044b1ec3915b6e59614aad4654a938b3fb04bb6a59854b511c1c9"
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
