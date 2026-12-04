# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.332"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.332/juno-cua-darwin-arm64.tar.gz"
      sha256 "58a67c4ef862bf1ab966847373340465e63b875d4d7933692e91f58f1b0c12f3"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.332/juno-cua-darwin-x64.tar.gz"
      sha256 "4f4c2cb55218fa1c7cf98d68a7835d3a65c6664b27d337056c3136be19898974"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
