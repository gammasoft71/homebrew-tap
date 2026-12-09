class Xcmake < Formula
  desc "Add CMake syntax highlighting to Xcode projects"
  homepage "https://gammasoft71.github.io"
  url "https://github.com/gammasoft71/xcmake/releases/download/v1.0/xcmake"
  version "1.0.0"
  sha256 "582ec3a33773e01b583c5e2b3f1f2f0a6a035b05b23eb77a6dbfa89b39dd7999"
  license "MIT"
  
  def install
    bin.install "xcmake"
  end
  
  test do
    assert_match "xcmake version #{version}", shell_output("#{bin}/xcmake --version")
    
    mkdir "build"
    (testpath/"build/Test.xcodeproj").mkpath
     (testpath/"build/Test.xcodeproj/project.pbxproj").write <<~EOS
      /* Begin PBXFileReference section */
      1234567890ABCDEF /* CMakeLists.txt */ = {isa = PBXFileReference; lastKnownFileType = text; path = CMakeLists.txt; sourceTree = "<group>"; };
      /* End PBXFileReference section */
    EOS
      
    system "#{bin}/xcmake", "-q"
    assert_match "explicitFileType = sourcecode.make;", (testpath/"build/Test.xcodeproj/project.pbxproj").read
  end
end
