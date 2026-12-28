# Written by scripts/brew-formula.sh v1.4.0 of https://github.com/guizmaii-opensource/blood-aws
# from the SHA256SUMS of that release. Do not edit it: run the script again.
class Baws < Formula
  desc "Command-line tool of blood-aws, an AWS SDK for the Blood language"
  homepage "https://guizmaii-opensource.github.io/blood-aws/"
  version "1.4.0"
  license "Apache-2.0"

  # The files of a release are the programs themselves, one for each system.
  on_macos do
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.4.0/baws-v1.4.0-macos-arm64"
      sha256 "cdb2813158609ef8be14566516be76b6114da500bcd1f44a0211fae986ce2ca1"
    end
    # The same file for a Mac with an Intel processor, so that the formula loads there:
    # `install` says on that Mac that there is no baws for it.
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.4.0/baws-v1.4.0-macos-arm64"
      sha256 "cdb2813158609ef8be14566516be76b6114da500bcd1f44a0211fae986ce2ca1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.4.0/baws-v1.4.0-linux-x86_64"
      sha256 "99c665e6c9f3e92be984e97aa178ccf4c920ccfc72b068fd9986abb11c1cdb42"
    end
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.4.0/baws-v1.4.0-linux-arm64"
      sha256 "e20b3d782ead45445f245e4bdce7650729129fd872eb8ec0271b42fc8f669708"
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
