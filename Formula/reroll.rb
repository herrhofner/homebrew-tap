class Reroll < Formula
  desc "Menu bar app that shows your public IP and gets a new one via UPnP"
  homepage "https://github.com/herrhofner/reroll"
  url "https://github.com/herrhofner/reroll/archive/refs/tags/v1.1.tar.gz"
  sha256 "304942af529c96a21bc67861aca18957c1fb59f75a2cb3539ccb45545ddce7e3"
  license "MIT"

  depends_on macos: :sonoma

  def install
    system "./build.sh", prefix
    (bin/"reroll").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_prefix}/Reroll.app"
    SH
  end

  def caveats
    <<~EOS
      Start the app with:
        reroll
      Allow access to the local network when macOS asks.
      The app then starts at login. Quit it before you upgrade or uninstall.
    EOS
  end

  test do
    assert_path_exists prefix/"Reroll.app/Contents/MacOS/reroll"
    system "/usr/bin/codesign", "--verify", "--strict", prefix/"Reroll.app"
  end
end
