class Revrs < Formula
  desc "Multi-agent code review supervisor"
  homepage "https://github.com/vilinski/revrs#readme"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vilinski/revrs/releases/download/v0.4.1/revrs-aarch64-apple-darwin.tar.xz"
      sha256 "630a073b7dccb4e7f39a9ac9abd4e8a2501557a787a1d9b85927d27ddf0fcc84"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vilinski/revrs/releases/download/v0.4.1/revrs-x86_64-apple-darwin.tar.xz"
      sha256 "37047f1d2f249d3c465d338b3e0ee13b72da185b8d21fcc574df51aa889266d8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vilinski/revrs/releases/download/v0.4.1/revrs-aarch64-unknown-linux-musl.tar.xz"
      sha256 "402c8c4464be7907ccf340b365d0a5a2149d02077a9e8f07bb2155b44906c248"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vilinski/revrs/releases/download/v0.4.1/revrs-x86_64-unknown-linux-musl.tar.xz"
      sha256 "dfb325befb00026d4e5cd3970d45fb9ebbf85b917483adc3f39aae5b5d0317b2"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "revrs"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "revrs"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "revrs"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "revrs"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
