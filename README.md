# Homebrew tap for zsherlock

[zsherlock](https://github.com/barbarkaragul-oss/zsherlock) is an unofficial fork of
ShellCheck with zsh support. On macOS (Apple silicon or Intel) or Linux (x86_64 or arm64):

    brew install barbarkaragul-oss/zsherlock/zsherlock

This installs the release archive that zsherlock's release workflow built for your system,
after checking it against the SHA-256 digest in the formula, and the manual page.

Each release archive also has a signed build provenance statement. With the
[GitHub CLI](https://cli.github.com/), this checks the archive that Homebrew downloaded
(give the version that `zsherlock --version` shows):

    gh attestation verify "$(brew --cache zsherlock)" -R barbarkaragul-oss/zsherlock \
        --signer-workflow barbarkaragul-oss/zsherlock/.github/workflows/build.yml \
        --source-ref refs/tags/v0.4.0 --deny-self-hosted-runners

For each change, the workflow in `.github/workflows/tests.yml` does the same on all four
kinds of system, after it audits the formula, installs zsherlock with it and runs its test.

zsherlock and this tap are licensed under the GNU General Public License, version 3
([LICENSE](LICENSE)).
