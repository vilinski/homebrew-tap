class Revrs < Formula
  desc "Multi-agent code review supervisor"
  homepage "https://github.com/vilinski/revrs#readme"
  version "0.4.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vilinski/revrs/releases/download/v0.4.2/revrs-aarch64-apple-darwin.tar.xz"
      sha256 "d4869221c3329aa535d5919616c9fe70c6993bf718252799f45cc9b19ab58903"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vilinski/revrs/releases/download/v0.4.2/revrs-x86_64-apple-darwin.tar.xz"
      sha256 "09f8da0f3fd673a00058f277b7d3c45c3fb9414f96a6c5e27441dc5ef3468128"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vilinski/revrs/releases/download/v0.4.2/revrs-aarch64-unknown-linux-musl.tar.xz"
      sha256 "46902b802ff3af9812aaed8f1e00b414d3b3ccfee8ddc324e55ef782127405e6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vilinski/revrs/releases/download/v0.4.2/revrs-x86_64-unknown-linux-musl.tar.xz"
      sha256 "16f4200b96ef6c0fa65d69a36bd9c4125d083845715da05908d67e8b9a828be1"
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
