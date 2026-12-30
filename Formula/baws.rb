# Written by scripts/brew-formula.sh v1.7.1 of https://github.com/guizmaii-opensource/blood-aws
# from the SHA256SUMS of that release. Do not edit it: run the script again.
class Baws < Formula
  desc "Command-line tool of blood-aws, an AWS SDK for the Blood language"
  homepage "https://guizmaii-opensource.github.io/blood-aws/"
  version "1.7.1"
  license "Apache-2.0"

  # The files of a release are the programs themselves, one for each system.
  on_macos do
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.7.1/baws-v1.7.1-macos-arm64"
      sha256 "d1144312fc0efb935612593ce4fdd8e0408a1196e964d7b23c648d3cf3dffc12"
    end
    # The same file for a Mac with an Intel processor, so that the formula loads there:
    # `install` says on that Mac that there is no baws for it.
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.7.1/baws-v1.7.1-macos-arm64"
      sha256 "d1144312fc0efb935612593ce4fdd8e0408a1196e964d7b23c648d3cf3dffc12"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.7.1/baws-v1.7.1-linux-x86_64"
      sha256 "170148e3f4650399c11d06522f27386022776a7d27bcd6b623c2b6cb2490760d"
    end
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.7.1/baws-v1.7.1-linux-arm64"
      sha256 "9ab1cedb2fa3ac4367dbf24eb8e22618451b036720e0f8d3eba90aa94a19ea71"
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
