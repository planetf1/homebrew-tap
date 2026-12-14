class Sks3200 < Formula
  desc "CLI + TUI manager for XikeStor SKS3200-8E2X switches"
  homepage "https://github.com/planetf1/sks32kmon"
  version "0.1.22"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.22/sks3200-aarch64-apple-darwin.tar.xz"
      sha256 "a14a0589593b450998f271f0e3c15a7e2f6639f14f898d038ab112f8d1168938"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.22/sks3200-x86_64-apple-darwin.tar.xz"
      sha256 "7073809203b91fa4c38eab2c49fc913d566079a0094f9205dee90f2801a3abdd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.22/sks3200-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c417c8c8cef3f9c787daeac94d199d6c747109ff1e82f1af75cb8f3f8dbd1f04"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.22/sks3200-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "41419afd84ccd816bbc97744cffad50ce84aac4f8cebb0924f0ec9049c2fae16"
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
