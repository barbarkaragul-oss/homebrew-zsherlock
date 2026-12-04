# zsherlock's own release archives, as its release workflow built them for each system.
# The SHA-256 digests are the ones GitHub shows for those release assets. Each archive also
# has a signed build provenance statement; README.md shows how to check it.
class Zsherlock < Formula
  desc "Static analysis and lint tool for shell scripts, with zsh support"
  homepage "https://github.com/barbarkaragul-oss/zsherlock"
  version "0.4.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v0.4.0/zsherlock-v0.4.0.darwin.aarch64.tar.xz"
      sha256 "fa0a5a73c6b918cdcdb4eada691a44b5760cee5f9d8e7155d369de06a5dc5348"
    end
    on_intel do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v0.4.0/zsherlock-v0.4.0.darwin.x86_64.tar.xz"
      sha256 "9ddbdf3da1fd05e307e49a1b777f2149d26e051ea5e294fa5a66ccccf17f6011"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v0.4.0/zsherlock-v0.4.0.linux.aarch64.tar.xz"
      sha256 "5e3a950d6bdbe569946ceae210eaa9218f7a1e6a78c9b4c02d3945dc013a79ae"
    end
    on_intel do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v0.4.0/zsherlock-v0.4.0.linux.x86_64.tar.xz"
      sha256 "0004863fb03fea2e7d77ad682429acef2a5a283538a5204b2dafbd3a634922b3"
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
