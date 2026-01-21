class Haiphen < Formula
  desc "Haiphen local gateway + CLI"
  homepage "https://github.com/JudeSafo/haiphen-cli"
  url "https://github.com/JudeSafo/haiphen-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "63c4b60737066a82bacf752207cdff46c7883b72af7b1c60fea87a5dea179beb"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
    ]
    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/haiphen"
  end

  test do
    assert_match "Haiphen", shell_output("#{bin}/haiphen --help")
  end
end
