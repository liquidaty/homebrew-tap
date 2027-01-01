class Jqrt < Formula
  desc "Command-line JSON processor compatible with jq 1.8.2"
  homepage "https://github.com/liquidaty/jqrt"
  url "https://github.com/liquidaty/jqrt/releases/download/v0.2.0/jqrt-v0.2.0-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "970d1e7d3172b6feff0d056db993292cc403e082e79657fb8fd583a204392246"
  license all_of: ["MIT", "BSD-2-Clause", "BSD-3-Clause", "BSL-1.0", "SunPro", "Unicode-3.0", "dtoa",
                   "ICU"]

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "jqrt"
    prefix.install "licenses"
  end

  test do
    assert_equal "2\n", pipe_output("#{bin}/jqrt .a[1]", '{"a":[1,2]}')
  end
end
