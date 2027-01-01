# Written by scripts/brew-formula.sh v2.1.0 of https://github.com/guizmaii-opensource/blood-aws
# from the SHA256SUMS of that release. Do not edit it: run the script again.
class Baws < Formula
  desc "Command-line tool of blood-aws, an AWS SDK for the Blood language"
  homepage "https://guizmaii-opensource.github.io/blood-aws/"
  version "2.1.0"
  license "Apache-2.0"

  # The files of a release are the programs themselves, one for each system.
  on_macos do
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v2.1.0/baws-v2.1.0-macos-arm64"
      sha256 "6506af1bcdf6dda1b62a0916ead3032271d381e0faa08beca503c9741466c6f6"
    end
    # The same file for a Mac with an Intel processor, so that the formula loads there:
    # `install` says on that Mac that there is no baws for it.
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v2.1.0/baws-v2.1.0-macos-arm64"
      sha256 "6506af1bcdf6dda1b62a0916ead3032271d381e0faa08beca503c9741466c6f6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v2.1.0/baws-v2.1.0-linux-x86_64"
      sha256 "d4049744bfd3547a657f3fb6fa4a2c5f92cfcfde004f643ae1128e8bb8284c47"
    end
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v2.1.0/baws-v2.1.0-linux-arm64"
      sha256 "9711629399e516b6041d5dae28ee2380813a8955a063ec8ba4cc803744a46056"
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
