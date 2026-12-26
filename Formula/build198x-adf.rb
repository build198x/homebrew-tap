class Build198xAdf < Formula
  desc "Create, master, verify, and inspect Amiga ADF floppy disk images (OFS/FFS) — the standalone ADF tool."
  homepage "https://build198x.github.io"
  version "0.14.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/build198x/build198x/releases/download/build198x-adf-v0.14.0/build198x-adf-aarch64-apple-darwin.tar.xz"
    sha256 "8bf45fb1a235a9b6d184488162fba74591c245f07c73becb55af5f2d7fccfad5"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/build198x/build198x/releases/download/build198x-adf-v0.14.0/build198x-adf-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c691c5b7bb17067d6ff1be7cc9b46b57a8944a2cd1341cead7fcb76eb2dc1b92"
    end
    if Hardware::CPU.intel?
      url "https://github.com/build198x/build198x/releases/download/build198x-adf-v0.14.0/build198x-adf-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "97051fe25ca8034a6890b32bf3f5ca4312bce611e1f63afd1e0ac89a85d625ad"
    end
  end
  license "GPL-2.0-or-later"
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/build198x/build198x/releases/download/build198x-adf-v0.10.1/build198x-adf-x86_64-apple-darwin.tar.xz"
    disable! date: "2026-12-23", because: "no longer supports Intel Macs. The last version that does is 0.10.1: https://github.com/build198x/build198x/releases/tag/build198x-adf-v0.10.1"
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
      bin.install "build198x-adf"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "build198x-adf"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "build198x-adf"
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
