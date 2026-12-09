class Xtd < Formula
  desc "Modern C++20/23 framework to create CLI, GUI and xUnit applications"
  homepage "https://gammasoft71.github.io/xtd"
  url "https://github.com/gammasoft71/xtd/archive/refs/tags/v0.1.2-beta.tar.gz"
  version "0.1.2-beta"
  sha256 "6d186a4ba7e8c09a185aa727bf05c82ad0b3dc8234219b1fb8a3a20a33ec5f3d"
  license "MIT"

  depends_on "cmake" => :build
  depends_on "wxwidgets"

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match "xtdc", shell_output("#{bin}/xtdc --version")
  end
end
