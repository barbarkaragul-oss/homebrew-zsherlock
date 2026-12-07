# zsherlock's own release archives, as its release workflow built them for each system.
# The SHA-256 digests are the ones GitHub shows for those release assets. Each archive also
# has a signed build provenance statement; README.md shows how to check it.
class Zsherlock < Formula
  desc "Static analysis and lint tool for shell scripts, with zsh support"
  homepage "https://github.com/barbarkaragul-oss/zsherlock"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.0.0/zsherlock-v1.0.0.darwin.aarch64.tar.xz"
      sha256 "d4e8134857f135589c1ec52a17b98e52a65d4459f0938e2deafeb2e379725273"
    end
    on_intel do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.0.0/zsherlock-v1.0.0.darwin.x86_64.tar.xz"
      sha256 "ea65cb7fc3e0cc8fc6b8ed64f13360bd16a0d8dc69b125dfa5d43b44e013397a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.0.0/zsherlock-v1.0.0.linux.aarch64.tar.xz"
      sha256 "944630ff6ad86ff4a1d86e743bccf6b7f78d7ee4e59166e3ac940debe71d2c92"
    end
    on_intel do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.0.0/zsherlock-v1.0.0.linux.x86_64.tar.xz"
      sha256 "78cc4f6b2117c9c55b673ef1455d16aa64d84c8ed27d79b196b2d9804d8f158a"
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
