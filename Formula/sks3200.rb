class Sks3200 < Formula
  desc "CLI + TUI manager for XikeStor SKS3200-8E2X switches"
  homepage "https://github.com/planetf1/sks32kmon"
  version "0.1.13"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.13/sks3200-aarch64-apple-darwin.tar.xz"
      sha256 "bfab47ca533041163eaac308af43fdfa2ebb2f792858e0db2a5392374ccc23f2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.13/sks3200-x86_64-apple-darwin.tar.xz"
      sha256 "fd55c486f367fa89897282aeb7696c999893915ff2d0ce54ccefbed513f787f1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.13/sks3200-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "45e18687659152db1c0710a0c1f46ee94705d4eba93b95ee4b9bafb4a3884328"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.13/sks3200-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a317d64b9f793cdb24d5c370d223b71398871b5d560e7f6b4f19a6d76e1e83b5"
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
