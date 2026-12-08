class Auditstream < Formula
  desc "CLI binary for the Auditstream database audit trail engine"
  homepage "https://auditstream.dev"
  version "0.2.9"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.9/auditstream-aarch64-apple-darwin.tar.xz"
      sha256 "fdf61e7235199f36f744d67bfb7760ae96881c7cf4649ec19313779f54c4fd3a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.9/auditstream-x86_64-apple-darwin.tar.xz"
      sha256 "60b0f0c0354942c266a8a3cb4c2dc784e6186e45c215ae4b7c67045a4cb8985e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.9/auditstream-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1fe9f59496755d73f52af7fd203be17ad3663645e28870a30b8a1369b054e77b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/auditstream/auditstream/releases/download/auditstream-v0.2.9/auditstream-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d644655a8ced4937e913ba0dede05be7dbc025be158a238c2986888c152ff6a2"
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
