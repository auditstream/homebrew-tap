class Auditstream < Formula
  desc "CLI binary for the Auditstream database audit trail engine"
  homepage "https://auditstream.dev"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.0/auditstream-aarch64-apple-darwin.tar.xz"
      sha256 "1e8645fb1f030fc34650674a82a4480c898974531e555ff7c9f090cc4380e4ed"
    end
    if Hardware::CPU.intel?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.0/auditstream-x86_64-apple-darwin.tar.xz"
      sha256 "d345af3017b71cee668d35ad82b7e623507825393048c602984b797120b84952"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.0/auditstream-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "afbe5a4b099d27801b478fc2794d2b62cc82da31c66aa179b22f6c01b6ecd51e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.0/auditstream-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1b3e00350d018b64063143da7e0433570959253d422f168851fb3c2fabb6ca0d"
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
end
