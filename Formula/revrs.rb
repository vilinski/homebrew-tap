class Revrs < Formula
  desc "Multi-agent code review supervisor"
  homepage "https://github.com/vilinski/revrs#readme"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vilinski/revrs/releases/download/v0.2.1/revrs-aarch64-apple-darwin.tar.xz"
      sha256 "98fa26899f997a6fbbf284075d102fd504b7d3e3c8aa06e03aab1c60258e28f3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vilinski/revrs/releases/download/v0.2.1/revrs-x86_64-apple-darwin.tar.xz"
      sha256 "354d9743ce643df75036247bf0c7c42ebf73527b89970d525b03e73540bf3a1e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vilinski/revrs/releases/download/v0.2.1/revrs-aarch64-unknown-linux-musl.tar.xz"
      sha256 "b0ddca1a4badfde7c2e46b71cf3c725335728093929337e45a6603402d3d4274"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vilinski/revrs/releases/download/v0.2.1/revrs-x86_64-unknown-linux-musl.tar.xz"
      sha256 "36926d472c5e367403dc6048a5df88d3814b0bd59eb82db0c853fd7f14a8be2b"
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
