# Written by scripts/brew-formula.sh v1.2.0 of https://github.com/guizmaii-opensource/blood-aws
# from the SHA256SUMS of that release. Do not edit it: run the script again.
class Baws < Formula
  desc "Command-line tool of blood-aws, an AWS SDK for the Blood language"
  homepage "https://guizmaii-opensource.github.io/blood-aws/"
  version "1.2.0"
  license "Apache-2.0"

  # The files of a release are the programs themselves, one for each system.
  on_macos do
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.2.0/baws-v1.2.0-macos-arm64"
      sha256 "a11554e8148a7dc805411b1bdeaf58a5a070ce110597d8af17729ce76e1baf16"
    end
    # The same file for a Mac with an Intel processor, so that the formula loads there:
    # `install` says on that Mac that there is no baws for it.
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.2.0/baws-v1.2.0-macos-arm64"
      sha256 "a11554e8148a7dc805411b1bdeaf58a5a070ce110597d8af17729ce76e1baf16"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.2.0/baws-v1.2.0-linux-x86_64"
      sha256 "d547c8632fd96ff13406dc2b3027b2bd39aece7d16f506184eaf38cd1b44e2cd"
    end
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.2.0/baws-v1.2.0-linux-arm64"
      sha256 "864704b3b476f67251d6937a99006fbc1559af7643207d024ddf0de0aa78c6f9"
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
