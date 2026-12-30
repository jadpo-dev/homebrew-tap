class Jadpo < Formula
  desc "The jadpo command"
  homepage "https://github.com/jadpo-dev/jadpo"
  version "0.10.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jadpo-dev/jadpo/releases/download/v0.10.1/jadpo-cli-aarch64-apple-darwin.tar.gz"
      sha256 "c8731940f29cd17e1d17694213f1f7803f9cae544a4fc1492a824181b4db8b66"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jadpo-dev/jadpo/releases/download/v0.10.1/jadpo-cli-x86_64-apple-darwin.tar.gz"
      sha256 "fe1c93bb7e07012586976346256c6a098bf4a311cdc676d5f33ea885e7a6f82d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jadpo-dev/jadpo/releases/download/v0.10.1/jadpo-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1ab2883ba5f4a13afb3fcfea0120626666cd7852ef0468e3c5a033fd391e8b75"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jadpo-dev/jadpo/releases/download/v0.10.1/jadpo-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e42dbd4269db76c7920531fa29c520b40bad4338b329d7a331ca71ebc2490ff"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "jadpo"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "jadpo"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "jadpo"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "jadpo"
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
