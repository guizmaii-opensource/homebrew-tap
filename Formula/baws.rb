# Written by scripts/brew-formula.sh v1.1.0 of https://github.com/guizmaii-opensource/blood-aws
# from the SHA256SUMS of that release. Do not edit it: run the script again.
class Baws < Formula
  desc "Command-line tool of blood-aws, an AWS SDK for the Blood language"
  homepage "https://guizmaii-opensource.github.io/blood-aws/"
  version "1.1.0"
  license "Apache-2.0"

  # The files of a release are the programs themselves, one for each system.
  on_macos do
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.1.0/baws-v1.1.0-macos-arm64"
      sha256 "fe96780f84b9267d8e359bdce08fd355bbdd86c858cfccb04dfb84a9440a20ba"
    end
    # The same file for a Mac with an Intel processor, so that the formula loads there:
    # `install` says on that Mac that no release carries a baws for it.
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.1.0/baws-v1.1.0-macos-arm64"
      sha256 "fe96780f84b9267d8e359bdce08fd355bbdd86c858cfccb04dfb84a9440a20ba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.1.0/baws-v1.1.0-linux-x86_64"
      sha256 "03e9ea0744134f018ff509c0db1a6d28314183ca9084737f7d7e55b4c0a39be1"
    end
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.1.0/baws-v1.1.0-linux-arm64"
      sha256 "6f2f5f16201d4f7c5c651636c2bc62bb5e92037c097ca8aaecb81386d2aeec2e"
    end
  end

  def install
    if OS.mac? && Hardware::CPU.intel?
      odie <<~EOS
        No release of blood-aws carries a baws for a Mac with an Intel processor.
        Build it from source instead, in a clone of v1.1.0 (it needs Blood):
            blood build baws.main --release -o baws
      EOS
    end
    # The download is the bare program, under the name it has in the release.
    program = Dir["baws-*"].first
    odie "the download holds no baws-* file" if program.nil?
    chmod 0755, program
    bin.install program => "baws"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/baws version")
  end
end
