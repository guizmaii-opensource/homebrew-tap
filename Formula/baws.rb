# Written by scripts/brew-formula.sh v1.8.1 of https://github.com/guizmaii-opensource/blood-aws
# from the SHA256SUMS of that release. Do not edit it: run the script again.
class Baws < Formula
  desc "Command-line tool of blood-aws, an AWS SDK for the Blood language"
  homepage "https://guizmaii-opensource.github.io/blood-aws/"
  version "1.8.1"
  license "Apache-2.0"

  # The files of a release are the programs themselves, one for each system.
  on_macos do
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.8.1/baws-v1.8.1-macos-arm64"
      sha256 "4d7d8cc0a11e1a7a181ba6dd5bb76820aefa041c81dbae736eb4fc4d4802b852"
    end
    # The same file for a Mac with an Intel processor, so that the formula loads there:
    # `install` says on that Mac that there is no baws for it.
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.8.1/baws-v1.8.1-macos-arm64"
      sha256 "4d7d8cc0a11e1a7a181ba6dd5bb76820aefa041c81dbae736eb4fc4d4802b852"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.8.1/baws-v1.8.1-linux-x86_64"
      sha256 "1a9f01f26ed5ca25d783651e754d253fdfbd70b298ed485071dab5e536605a96"
    end
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.8.1/baws-v1.8.1-linux-arm64"
      sha256 "136c910704f0b4094a9bbef903fa2ea58f549d2022e40b81eeff78bb7c4ea069"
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
