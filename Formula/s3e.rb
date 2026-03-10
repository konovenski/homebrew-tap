class S3e < Formula
  desc "Navigate S3 with tab completion"
  homepage "https://github.com/konovenski/s3e"
  url "https://github.com/konovenski/s3e/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c930f92d736e1fce7f3b6d7d0e07e4bb97c7d0e0e4df18e370427af591daa035"
  license "MIT"

  depends_on "awscli"
  depends_on "jq"

  def install
    bin.install "s3e"
  end

  def caveats
    <<~EOS
      To enable tab completion, add to your ~/.zshrc (or ~/.bashrc):
        eval "$(s3e --setup-completion)"
      Then restart your shell.
    EOS
  end

  test do
    assert_match "s3e - Navigate S3", shell_output("#{bin}/s3e --help")
  end
end
