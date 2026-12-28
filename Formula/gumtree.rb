class Gumtree < Formula
  desc "Tree differencing tool for source code"
  homepage "https://github.com/GumTreeDiff/gumtree"
  url "https://github.com/GumTreeDiff/gumtree/releases/download/v5.0.0/gumtree-5.0.0.zip"
  sha256 "c2a19f8cf97ff39ece6099276fbb78067615cbb2399285b7e56aaf79228e5194"
  license "LGPL-3.0-or-later"

  depends_on "openjdk@25"

  def install
    libexec.install Dir["*"]
    # GumTree's launcher uses JAVA_HOME before the PATH.
    (bin/"gumtree").write_env_script libexec/"bin/gumtree", Language::Java.java_home_env("25")
  end

  test do
    (testpath/"A.java").write "class A { int f() { return 1; } }"
    (testpath/"B.java").write "class A { int f() { return 2; } }"
    output = shell_output("#{bin}/gumtree textdiff #{testpath}/A.java #{testpath}/B.java")
    assert_match "update-node", output
  end
end
