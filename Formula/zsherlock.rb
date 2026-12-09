# zsherlock's own release archives, as its release workflow built them for each system.
# The SHA-256 digests are the ones GitHub shows for those release assets. Each archive also
# has a signed build provenance statement; README.md shows how to check it.
class Zsherlock < Formula
  desc "Static analysis and lint tool for shell scripts, with zsh support"
  homepage "https://github.com/barbarkaragul-oss/zsherlock"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.1.0/zsherlock-v1.1.0.darwin.aarch64.tar.xz"
      sha256 "cb5e7a23a543ebaf6a2f9c40eee0a6b96b5bc255e563fcfe52e69f54629bf97a"
    end
    on_intel do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.1.0/zsherlock-v1.1.0.darwin.x86_64.tar.xz"
      sha256 "a9e7d78dc675729eb56eed0445d06432e6e2fabdd3d67f04ac17df7c191ca5b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.1.0/zsherlock-v1.1.0.linux.aarch64.tar.xz"
      sha256 "c79b30e601b2eaa25ee0a1f2fc462ab4d61279042de868dbdb76850a62eb9909"
    end
    on_intel do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.1.0/zsherlock-v1.1.0.linux.x86_64.tar.xz"
      sha256 "a0840ce621769d946a2587e11ae342b3fd4aca90b84b15082bd385939ebf59ac"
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
