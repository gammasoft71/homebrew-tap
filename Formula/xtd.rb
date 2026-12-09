class Xtd < Formula
  desc "xtd (pronounced "extend") is a modern C++20/23 framework to create console (CLI), forms (GUI) and unit test (xUnit) multiplatform applications and libraries."
  homepage "https://gammasoft71.github.io/xtd"
  version "0.1.2-beta"
  url "https://github.com/gammasoft71/xtd/archive/refs/tags/v0.1.2-beta.tar.gz"
  sha256 "2a161ba386d987c074a3a43ff9a138518fea8f5324f0f7c14104acb9171e249d"
  license "MIT"

  depends_on "cmake" => :build
  depends_on "wxwidgets" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build", "--target", "install"
  end

  test do
    system "xtdc", "--version"
  end
end
