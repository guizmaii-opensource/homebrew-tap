# Written by scripts/brew-formula.sh v2.0.0 of https://github.com/guizmaii-opensource/blood-aws
# from the SHA256SUMS of that release. Do not edit it: run the script again.
class Baws < Formula
  desc "Command-line tool of blood-aws, an AWS SDK for the Blood language"
  homepage "https://guizmaii-opensource.github.io/blood-aws/"
  version "2.0.0"
  license "Apache-2.0"

  # The files of a release are the programs themselves, one for each system.
  on_macos do
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v2.0.0/baws-v2.0.0-macos-arm64"
      sha256 "7ef1867142ef6456cd4ed9199811fcb80e1df806a89f311f660d36b78c2ce7a4"
    end
    # The same file for a Mac with an Intel processor, so that the formula loads there:
    # `install` says on that Mac that there is no baws for it.
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v2.0.0/baws-v2.0.0-macos-arm64"
      sha256 "7ef1867142ef6456cd4ed9199811fcb80e1df806a89f311f660d36b78c2ce7a4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v2.0.0/baws-v2.0.0-linux-x86_64"
      sha256 "a8d8ddf97fe45152cb3a565b3d9c65c66d4ab6674fad735d27b7347e8f4251cf"
    end
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v2.0.0/baws-v2.0.0-linux-arm64"
      sha256 "8d20d35888d3bc654c47a5cda218fa7999635ec5045110f53285d476e0dd1029"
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
