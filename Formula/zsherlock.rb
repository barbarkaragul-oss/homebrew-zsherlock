# zsherlock's own release archives, as its release workflow built them for each system.
# The SHA-256 digests are the ones GitHub shows for those release assets. Each archive also
# has a signed build provenance statement; README.md shows how to check it.
class Zsherlock < Formula
  desc "Static analysis and lint tool for shell scripts, with zsh support"
  homepage "https://github.com/barbarkaragul-oss/zsherlock"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.0.1/zsherlock-v1.0.1.darwin.aarch64.tar.xz"
      sha256 "e47f4aad41e6b0b96c7d8727595a418cc234c6e0f2dd8e67c7183f4e98e310ce"
    end
    on_intel do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.0.1/zsherlock-v1.0.1.darwin.x86_64.tar.xz"
      sha256 "bcd350e3e4eeae286e78485b2f594460ef7ab4509a502c7666db94810875ef1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.0.1/zsherlock-v1.0.1.linux.aarch64.tar.xz"
      sha256 "482c335849113c5df70a3c06a38983c4bb227f1edf17becc6bd81eea619e8b6d"
    end
    on_intel do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.0.1/zsherlock-v1.0.1.linux.x86_64.tar.xz"
      sha256 "a49043336c0513a891d56c29c1b46e2041e2fd230ae0220e3d0713004571d4a9"
    end
  end

  def install
    bin.install "zsherlock"
    man1.install "zsherlock.1"
  end

  test do
    assert_match "zsherlock #{version} ", shell_output("#{bin}/zsherlock --version")

    # zsh does not split an unquoted parameter, so this zsh script gets no warning...
    (testpath/"greet.zsh").write <<~ZSH
      #!/bin/zsh
      name=$1
      print -r -- Hello ${(U)name}
    ZSH
    assert_empty shell_output("#{bin}/zsherlock greet.zsh")

    # ...while sh does, so the same use of a parameter in an sh script does.
    (testpath/"greet.sh").write <<~SH
      #!/bin/sh
      name=$1
      echo Hello $name
    SH
    assert_match "SC2086", shell_output("#{bin}/zsherlock greet.sh", 1)
  end
end
