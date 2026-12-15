class Sks3200 < Formula
  desc "CLI + TUI manager for XikeStor SKS3200-8E2X switches"
  homepage "https://github.com/planetf1/sks32kmon"
  version "0.1.23"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.23/sks3200-aarch64-apple-darwin.tar.xz"
      sha256 "0cfd8288c57b0d2a949c59ea5bda88a446dc6bca7063c3f3e174cf5943f09556"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.23/sks3200-x86_64-apple-darwin.tar.xz"
      sha256 "847b384a27c313da8acff9c2045868b51b102b46f996cffdcd8f1dda93240453"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.23/sks3200-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e178a8d5f8115280ace12ab20d094c46e3db68b88b8f560c2edb5f28456283a3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.23/sks3200-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e13b6735a61626e258c7c012db9984623ff4a9788ea36a85a65cca14bf4958ca"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "sks3200"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "sks3200"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "sks3200"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "sks3200"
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
