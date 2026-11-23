class Monarch < Formula
  desc "An attention-first terminal multiplexer for AI coding agents"
  homepage "https://github.com/cooksterj/monarch"
  version "0.1.9"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cooksterj/monarch/releases/download/v0.1.9/monarch-mux-aarch64-apple-darwin.tar.xz"
      sha256 "8378e601dd5223f7b475be21200d9b734049af64b08a5b2dee2fc3a22b00090f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cooksterj/monarch/releases/download/v0.1.9/monarch-mux-x86_64-apple-darwin.tar.xz"
      sha256 "6b6f5822c5bb38fa052c5359e9c7091ae85bc0bdebdb067effb9188e065ceef3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/cooksterj/monarch/releases/download/v0.1.9/monarch-mux-aarch64-unknown-linux-musl.tar.xz"
      sha256 "dcc0d176898a6564a83db02bd89b4d0cd547e3a8d8664f6e29b06c098c708421"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cooksterj/monarch/releases/download/v0.1.9/monarch-mux-x86_64-unknown-linux-musl.tar.xz"
      sha256 "d233d39aeaefbcebb4e7eaa488889062b68c649c56d3aed4df95b75dccde13bd"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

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
      bin.install "monarch"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "monarch"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "monarch"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "monarch"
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
