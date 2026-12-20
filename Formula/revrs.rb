class Revrs < Formula
  desc "Multi-agent code review supervisor"
  homepage "https://github.com/vilinski/revrs#readme"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vilinski/revrs/releases/download/v0.3.0/revrs-aarch64-apple-darwin.tar.xz"
      sha256 "995397e887fb00773b0ff4e37aa4136a4dde09ff58d9fd41a48ff6e473d9795e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vilinski/revrs/releases/download/v0.3.0/revrs-x86_64-apple-darwin.tar.xz"
      sha256 "5799617b5bbf6bccc960fff47c7bf833ef8334601d9b22ee4c940428b110dd67"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vilinski/revrs/releases/download/v0.3.0/revrs-aarch64-unknown-linux-musl.tar.xz"
      sha256 "522a6301721e4939bb01e54a984adb02fcc25075f7e00f3d5bdbadf3c2abb425"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vilinski/revrs/releases/download/v0.3.0/revrs-x86_64-unknown-linux-musl.tar.xz"
      sha256 "6fafa6ed6ca13a081b0c03f540934d550d10489a474bfd0c96ee810674911007"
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
