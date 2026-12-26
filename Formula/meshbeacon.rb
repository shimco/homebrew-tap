class Meshbeacon < Formula
  desc "Local LAN media gateway and smart TV autodiscovery beacon"
  homepage "https://shimmin.co/logs/meshbeacon-smart-tvs-wireguard-go"
  version "0.8.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shimco/meshbeacon/releases/download/v0.8.6/meshbeacon_darwin_arm64.tar.gz"
      sha256 "87b2449ef051a3c78eb5c488f338b97a99dfb023db469f86f757616da5b3f684"
    else
      url "https://github.com/shimco/meshbeacon/releases/download/v0.8.6/meshbeacon_darwin_amd64.tar.gz"
      sha256 "44e8fd4debdc115a8b8f4de9a7417dd4d7b434b7367e2a6a4b837e6b96fb5c00"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/shimco/meshbeacon/releases/download/v0.8.6/meshbeacon_linux_arm64.tar.gz"
      sha256 "02250cba3885f69d51e4b951d067e161212e39dd5fecd10cdcfce0139dfa32e6"
    elsif Hardware::CPU.intel?
      url "https://github.com/shimco/meshbeacon/releases/download/v0.8.6/meshbeacon_linux_amd64.tar.gz"
      sha256 "84de73106cf79244cd3a07daf690e7b8602e46390ac4cc604cdf5fad5d946d5d"
    end
  end

  def install
    bin.install "meshbeacon"
    (etc/"meshbeacon").install "meshbeacon.example.json" => "meshbeacon.json" unless (etc/"meshbeacon/meshbeacon.json").exist?
  end

  service do
    run [opt_bin/"meshbeacon", "-config", etc/"meshbeacon/meshbeacon.json"]
    keep_alive true
    log_path var/"log/meshbeacon.log"
    error_log_path var/"log/meshbeacon.log"
  end

  test do
    system "#{bin}/meshbeacon", "-version"
  end
end
