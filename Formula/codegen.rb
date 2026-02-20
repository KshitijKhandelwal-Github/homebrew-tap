class Codegen < Formula
  desc "AI-powered CLI tool for generating documentation and Docker files"
  homepage "https://github.com/KshitijKhandelwal-Github/CodeGen"
  url "https://github.com/KshitijKhandelwal-Github/CodeGen/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ef02eaed31a0874f966d3a8fb7844939c9e9f36e36aa930901c29ebbf7793857"
  license "MIT"

  depends_on "go" => :build

  def install
    system "make", "build"
    bin.install "bin/codegen"
  end

  test do
    assert_match "codegen version", shell_output("#{bin}/codegen --version")
  end
end
