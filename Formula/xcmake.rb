class Xcmake < Formula
  desc "Add CMake syntax highlighting to Xcode projects"
  homepage "https://github.com"
  url "https://github.com"
  version "1.0.0"
  sha256 "ff9f714e510f15f17757d3f38520180dec81c6888acabdbba9808cb3dac75dea"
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
