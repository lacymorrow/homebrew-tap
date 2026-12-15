# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.345"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.345/juno-cua-darwin-arm64.tar.gz"
      sha256 "b39f2ff22c37495a696a16e8072cbdeb3556ad176b374cd93df3f86f67ca41eb"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.345/juno-cua-darwin-x64.tar.gz"
      sha256 "41a78ee8dbca4d8c62b1614e70256812fa286311045d4c6023d05ee81e5d98c0"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
