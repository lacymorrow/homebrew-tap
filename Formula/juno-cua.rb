# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.316"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.316/juno-cua-darwin-arm64.tar.gz"
      sha256 "4e8c74ae82484653ca0b820d02d9b5dcd6b6b527a92ee406c3354821df9042b4"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.316/juno-cua-darwin-x64.tar.gz"
      sha256 "d3039ea083bc1ee6766d0b752c1552e492721a47729e8d8df956bb042bd283fc"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
