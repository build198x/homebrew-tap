class Build198x < Formula
  desc "The 198x family's build-tools pipeline — asset conversion, data packing, and media mastering for retro targets."
  homepage "https://build198x.github.io"
  version "0.12.2"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/build198x/build198x/releases/download/build198x-v0.12.2/build198x-aarch64-apple-darwin.tar.xz"
    sha256 "d968e4e6505496838cf7eb22ce5b79c19ab4e1a7a5b5cab405d3cd7cfe582952"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/build198x/build198x/releases/download/build198x-v0.12.2/build198x-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9aeab517bafe25d742da80948da36e9570a05e3176023b8656115d4ae95188f3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/build198x/build198x/releases/download/build198x-v0.12.2/build198x-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "21e01e4f860904f1681febf064b4316523f63a6740e707100ecf80397258f7c2"
    end
  end
  license "GPL-2.0-or-later"
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/build198x/build198x/releases/download/build198x-v0.10.1/build198x-x86_64-apple-darwin.tar.xz"
    disable! date: "2026-12-23", because: "no longer supports Intel Macs. The last version that does is 0.10.1: https://github.com/build198x/build198x/releases/tag/build198x-v0.10.1"
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "build198x"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "build198x"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "build198x"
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
