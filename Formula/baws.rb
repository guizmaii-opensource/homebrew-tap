# Written by scripts/brew-formula.sh v1.5.0 of https://github.com/guizmaii-opensource/blood-aws
# from the SHA256SUMS of that release. Do not edit it: run the script again.
class Baws < Formula
  desc "Command-line tool of blood-aws, an AWS SDK for the Blood language"
  homepage "https://guizmaii-opensource.github.io/blood-aws/"
  version "1.5.0"
  license "Apache-2.0"

  # The files of a release are the programs themselves, one for each system.
  on_macos do
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.5.0/baws-v1.5.0-macos-arm64"
      sha256 "04c71fd9d0bc8f7524612ebfb9caef55674555a1e62d1d850505b0b5d090e70d"
    end
    # The same file for a Mac with an Intel processor, so that the formula loads there:
    # `install` says on that Mac that there is no baws for it.
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.5.0/baws-v1.5.0-macos-arm64"
      sha256 "04c71fd9d0bc8f7524612ebfb9caef55674555a1e62d1d850505b0b5d090e70d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.5.0/baws-v1.5.0-linux-x86_64"
      sha256 "d4020c3602371644c90aadb03ba13c3f22a5d0e2173c64a74bffcba6ee2abeff"
    end
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.5.0/baws-v1.5.0-linux-arm64"
      sha256 "13bad3439184486a01603fd35a11eb5f6a0ce562864003a339e7c6149e91f0b7"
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
