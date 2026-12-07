class Auditstream < Formula
  desc "CLI binary for the Auditstream database audit trail engine"
  homepage "https://auditstream.dev"
  version "0.2.8"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.8/auditstream-aarch64-apple-darwin.tar.xz"
      sha256 "9770b7a73841832386ce8b0a029432e7754b18991fd1f07362caa1f2f9416ac0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.8/auditstream-x86_64-apple-darwin.tar.xz"
      sha256 "b5dceec27ef5ca3dcc9e3d44f907e610c0eaad85423ffc2210fa3694587238c2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.8/auditstream-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "90aca39c2ad60a84ace1659c1f893a365ebd43c5bdf81c06cece3a218dce6b87"
    end
    if Hardware::CPU.intel?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.8/auditstream-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "55f102166718c6d2bc6b3544470b803bf4429dcbf0509afb96b417a439d4b396"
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
