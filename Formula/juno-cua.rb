# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.339"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.339/juno-cua-darwin-arm64.tar.gz"
      sha256 "f62f6520f55da53eb651981d3fde96133facb4ca94ce5297d80336ecbb5d7bfb"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.339/juno-cua-darwin-x64.tar.gz"
      sha256 "c5260917173700709c01c96b5f92f4e939e8662466c89a3bbc00d4adde79f887"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
