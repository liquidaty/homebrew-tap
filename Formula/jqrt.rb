class Jqrt < Formula
  desc "Command-line JSON processor compatible with jq 1.8.2"
  homepage "https://github.com/liquidaty/jqrt"
  version "0.1.0"
  license all_of: ["MIT", "BSD-2-Clause", "BSL-1.0", "SunPro", "Unicode-3.0"]

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/liquidaty/jqrt/releases/download/v0.1.0/jqrt-v0.1.0-macos-arm64.tar.gz"
    sha256 "5933ee6130983f5096f39a7a5535a3b149dcc2aaed6d93c63e666647d2f8723a"
  else
    url "https://github.com/liquidaty/jqrt/releases/download/v0.1.0/jqrt-v0.1.0-macos-x86_64.tar.gz"
    sha256 "1f86da0e596cf1dfb0c72007f1743cd1dae823a56cefe4ec9f1ba576625d941b"
  end

  def install
    bin.install "jqrt"
    prefix.install "licenses"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jqrt .a[1]", '{"a":[1,2]}')
  end
end
