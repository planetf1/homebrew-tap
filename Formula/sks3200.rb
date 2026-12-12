class Sks3200 < Formula
  desc "CLI + TUI manager for XikeStor SKS3200-8E2X switches"
  homepage "https://github.com/planetf1/sks32kmon"
  version "0.1.15"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.15/sks3200-aarch64-apple-darwin.tar.xz"
      sha256 "20a114b28e8755c01958501da6b760b68604c3ac6de3d23642a196a4c3f7980a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.15/sks3200-x86_64-apple-darwin.tar.xz"
      sha256 "501011857c96a6cca210e8fd7942f501910764ad7da168d056857ecc8fce82bb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.15/sks3200-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "55ec65d2ccaaf63a4787fd1f9f569629c1b191899dd89950a153fd98560e90aa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/planetf1/sks32kmon/releases/download/v0.1.15/sks3200-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9c18d49c20b1ecb04fd2031ecc0312c7a56e5a52549a95845c54d4228bdad834"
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
