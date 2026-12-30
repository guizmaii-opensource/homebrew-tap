# Written by scripts/brew-formula.sh v1.7.0 of https://github.com/guizmaii-opensource/blood-aws
# from the SHA256SUMS of that release. Do not edit it: run the script again.
class Baws < Formula
  desc "Command-line tool of blood-aws, an AWS SDK for the Blood language"
  homepage "https://guizmaii-opensource.github.io/blood-aws/"
  version "1.7.0"
  license "Apache-2.0"

  # The files of a release are the programs themselves, one for each system.
  on_macos do
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.7.0/baws-v1.7.0-macos-arm64"
      sha256 "ce56902e051e2180c8f29cf5fae9f9d9df69e1868377bf9ddadb70925a493fe1"
    end
    # The same file for a Mac with an Intel processor, so that the formula loads there:
    # `install` says on that Mac that there is no baws for it.
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.7.0/baws-v1.7.0-macos-arm64"
      sha256 "ce56902e051e2180c8f29cf5fae9f9d9df69e1868377bf9ddadb70925a493fe1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.7.0/baws-v1.7.0-linux-x86_64"
      sha256 "8e2d5aba7ad15dbef5489194ee4800c89687e568305e6874642efea68b764ebf"
    end
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.7.0/baws-v1.7.0-linux-arm64"
      sha256 "f36fbbcfd7818a37536ef21bf3fd245658507769f42de852d936d49d754d80ba"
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
