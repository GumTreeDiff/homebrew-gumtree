class Gumtree < Formula
  desc "Tree differencing tool for source code"
  homepage "https://github.com/GumTreeDiff/gumtree"
  url "https://github.com/GumTreeDiff/gumtree/releases/download/v4.1.0/gumtree-4.1.0.zip"
  sha256 "8c7104c4da5019551a92246a0973f67f48d9655425b3241e1b5203b1d4191552"
  license "LGPL-3.0-or-later"

  depends_on "openjdk@17"

  def install
    libexec.install Dir["*"]
    # GumTree's launcher uses JAVA_HOME before the PATH.
    (bin/"gumtree").write_env_script libexec/"bin/gumtree", Language::Java.java_home_env("17")
  end

  test do
    (testpath/"A.java").write "class A { int f() { return 1; } }"
    (testpath/"B.java").write "class A { int f() { return 2; } }"
    output = shell_output("#{bin}/gumtree textdiff #{testpath}/A.java #{testpath}/B.java")
    assert_match "update-node", output
  end
end
