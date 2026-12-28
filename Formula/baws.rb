# Written by scripts/brew-formula.sh v1.6.0 of https://github.com/guizmaii-opensource/blood-aws
# from the SHA256SUMS of that release. Do not edit it: run the script again.
class Baws < Formula
  desc "Command-line tool of blood-aws, an AWS SDK for the Blood language"
  homepage "https://guizmaii-opensource.github.io/blood-aws/"
  version "1.6.0"
  license "Apache-2.0"

  # The files of a release are the programs themselves, one for each system.
  on_macos do
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.6.0/baws-v1.6.0-macos-arm64"
      sha256 "1aec9a6e1069dbc52c7850763c87b1b099816cdd07c8148285e0be1e755784f0"
    end
    # The same file for a Mac with an Intel processor, so that the formula loads there:
    # `install` says on that Mac that there is no baws for it.
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.6.0/baws-v1.6.0-macos-arm64"
      sha256 "1aec9a6e1069dbc52c7850763c87b1b099816cdd07c8148285e0be1e755784f0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.6.0/baws-v1.6.0-linux-x86_64"
      sha256 "1221b54363269cf0160421e846091d4fc628d892fd55d365b7c9ca0f03e6b7b4"
    end
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.6.0/baws-v1.6.0-linux-arm64"
      sha256 "daf7ac5ac0e3ae392283900ef3c814b916d74f95e6359918a6bbb619973a1469"
    end
  end

  def install
    if OS.mac? && Hardware::CPU.intel?
      odie <<~EOS
        There is no baws for a Mac with an Intel processor:
        Blood has no toolchain for that system.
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
