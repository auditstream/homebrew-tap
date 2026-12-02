class Auditstream < Formula
  desc "CLI binary for the Auditstream database audit trail engine"
  homepage "https://auditstream.dev"
  version "0.2.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.6/auditstream-aarch64-apple-darwin.tar.xz"
      sha256 "b78cb0283ff17bce6cfd8a237e05fe554b488087520c609660d26f025251f6cc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.6/auditstream-x86_64-apple-darwin.tar.xz"
      sha256 "1696dba79e3375587f1acda0025253895bb3fafbadfff20ae6c8335eb9491608"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.6/auditstream-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "14d7240cb81250848d9cb58b2c88e09b989c0c778ab45b753d0f1bc6d5ebdd46"
    end
    if Hardware::CPU.intel?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.6/auditstream-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0a9fbec0fb71705c710a0f6513e6795aa6a27db151b22cbb6e58b31a794e27ac"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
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
      bin.install "auditstream"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "auditstream"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "auditstream"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "auditstream"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    assert_match "auditstream #{version}", shell_output("#{bin}/auditstream --version")
  end
end
