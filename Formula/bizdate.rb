class Bizdate < Formula
  desc "その日が月の最初 / 最後の業務日かどうかを判定する CLI"
  homepage "https://github.com/kiyohara/bizdate"
  version "0.1.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/kiyohara/bizdate/releases/download/v0.1.0/bizdate-aarch64-apple-darwin.tar.gz"
    sha256 "eafeee3eba5ddd68a02564570af5fd0b1cc69eba45d52276af96fa39183042f5"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kiyohara/bizdate/releases/download/v0.1.0/bizdate-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "460cbd62813e210e346278706cde1fa002c607d1e2fafcb95769a957074b51a1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kiyohara/bizdate/releases/download/v0.1.0/bizdate-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6b8d89ecc50f187cd0e1155c89ebe2d2a01021653280d49932892af552be1cd"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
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
      bin.install "bizdate"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "bizdate"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "bizdate"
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
    assert_match "bizdate #{version}", shell_output("#{bin}/bizdate --version")
    assert_path_exists pkgshare/"THIRD-PARTY-LICENSES.md"
  end
end
