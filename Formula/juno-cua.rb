# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.329"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.329/juno-cua-darwin-arm64.tar.gz"
      sha256 "00abe180ecb37c742d3b2540af9e71a0b7b744e201fd065e94427cc5603b6da4"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.329/juno-cua-darwin-x64.tar.gz"
      sha256 "41c6b65252ae13f5b5eaa097af0f6be3f7cee15189d08e46345dd04d9313f4d6"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
