class Revrs < Formula
  desc "Multi-agent code review supervisor"
  homepage "https://github.com/vilinski/revrs#readme"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vilinski/revrs/releases/download/v0.4.0/revrs-aarch64-apple-darwin.tar.xz"
      sha256 "29eae62bce9438e91e20c6e3d3763b1c33d31dacbeb117a042f47dc8c94bf635"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vilinski/revrs/releases/download/v0.4.0/revrs-x86_64-apple-darwin.tar.xz"
      sha256 "67785eb71f4c803db1171077f06e71455517c9ceef981a35f49e046cd7dafb49"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vilinski/revrs/releases/download/v0.4.0/revrs-aarch64-unknown-linux-musl.tar.xz"
      sha256 "549993a4e234f6cb27b7d9a27f00250dc5901b7ecf3b4fd9d24d635fc9a9c56a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vilinski/revrs/releases/download/v0.4.0/revrs-x86_64-unknown-linux-musl.tar.xz"
      sha256 "48ef3aafd5b11c6987e1430d4fb95c49d399070e82f4f03e28f4a4d47bfa61fb"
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
