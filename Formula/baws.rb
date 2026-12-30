# Written by scripts/brew-formula.sh v1.8.0 of https://github.com/guizmaii-opensource/blood-aws
# from the SHA256SUMS of that release. Do not edit it: run the script again.
class Baws < Formula
  desc "Command-line tool of blood-aws, an AWS SDK for the Blood language"
  homepage "https://guizmaii-opensource.github.io/blood-aws/"
  version "1.8.0"
  license "Apache-2.0"

  # The files of a release are the programs themselves, one for each system.
  on_macos do
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.8.0/baws-v1.8.0-macos-arm64"
      sha256 "489d6a31b5e9eee527de9a6721602475a9db4e35324ea7aab05ef2e141779396"
    end
    # The same file for a Mac with an Intel processor, so that the formula loads there:
    # `install` says on that Mac that there is no baws for it.
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.8.0/baws-v1.8.0-macos-arm64"
      sha256 "489d6a31b5e9eee527de9a6721602475a9db4e35324ea7aab05ef2e141779396"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.8.0/baws-v1.8.0-linux-x86_64"
      sha256 "415623047cec933cdc247db576f552af922d3833cdfa248a57798dcc1fda9352"
    end
    on_arm do
      url "https://github.com/guizmaii-opensource/blood-aws/releases/download/v1.8.0/baws-v1.8.0-linux-arm64"
      sha256 "6338d164eeb94b537bdbf219b757b5d1e8683cfd32d2935b4c13099479d78392"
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
