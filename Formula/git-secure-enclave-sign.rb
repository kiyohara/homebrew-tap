class GitSecureEnclaveSign < Formula
  desc "Sign Git commits with Secure Enclave P-384 keys"
  homepage "https://github.com/kiyohara/git-secure-enclave-sign"
  url "https://github.com/kiyohara/git-secure-enclave-sign/releases/download/v0.1.0/git-secure-enclave-sign-0.1.0-macos-arm64.tar.gz"
  version "0.1.0"
  sha256 "a7cd085c426f395d2caa6350a9ed1375458e4f3f68dd7b2269bae6c16e689464"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "git-secure-enclave-sign"
  end

  test do
    assert_match "list-public-keys", shell_output("#{bin}/git-secure-enclave-sign --help")
  end
end
