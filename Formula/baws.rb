# Written by scripts/brew-formula.sh v1.3.0 of https://github.com/guizmaii-opensource/blood-aws
# from the SHA256SUMS of that release. Do not edit it: run the script again.
class Baws < Formula
  desc "Command-line tool of blood-aws, an AWS SDK for the Blood language"
  homepage "https://guizmaii-opensource.github.io/blood-aws/"
  version "1.3.0"
  license "Apache-2.0"

  # The files of a release are the programs themselves, one for each system.
  on_macos do
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.3.0/baws-v1.3.0-macos-arm64"
      sha256 "0687afea2ba7c67912662c3e41574039ef69c839135d1a0690505a68630e4fb2"
    end
    # The same file for a Mac with an Intel processor, so that the formula loads there:
    # `install` says on that Mac that there is no baws for it.
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.3.0/baws-v1.3.0-macos-arm64"
      sha256 "0687afea2ba7c67912662c3e41574039ef69c839135d1a0690505a68630e4fb2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.3.0/baws-v1.3.0-linux-x86_64"
      sha256 "57047e4ac35de33db9d6161103ede724c43115f164740e01d2f620bace8a13b4"
    end
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.3.0/baws-v1.3.0-linux-arm64"
      sha256 "4c857aae5b14afb8117fc569c0f872982dfe322beb55446af39d66332286aa0a"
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
