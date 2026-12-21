# zsherlock's own release archives, as its release workflow built them for each system.
# The SHA-256 digests are the ones GitHub shows for those release assets. Each archive also
# has a signed build provenance statement; README.md shows how to check it.
class Zsherlock < Formula
  desc "Static analysis and lint tool for shell scripts, with zsh support"
  homepage "https://github.com/barbarkaragul-oss/zsherlock"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.2.0/zsherlock-v1.2.0.darwin.aarch64.tar.xz"
      sha256 "5e407f658d35229e4c83097a7169b12396faa82699542f3b8a1ac1e0e7451905"
    end
    on_intel do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.2.0/zsherlock-v1.2.0.darwin.x86_64.tar.xz"
      sha256 "5b986132565f23b7244b9dd1fba76152e7763247668223c9cd6a1f4cdd1210bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.2.0/zsherlock-v1.2.0.linux.aarch64.tar.xz"
      sha256 "b57a09b9fa5fd340ce51db04d91e97856d093f23ed849a7891594a1f32607627"
    end
    on_intel do
      url "https://github.com/barbarkaragul-oss/zsherlock/releases/download/v1.2.0/zsherlock-v1.2.0.linux.x86_64.tar.xz"
      sha256 "df89ea04b4caf7e07bc4973fbbd5cf6902be02b53e40e7d489cab257cbf2609b"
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
