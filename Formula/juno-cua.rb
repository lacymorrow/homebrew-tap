# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.318"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.318/juno-cua-darwin-arm64.tar.gz"
      sha256 "a3484ce29b4a9a9a870e59355f54f9978541b1806500fe8c6de39d55c9047111"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.318/juno-cua-darwin-x64.tar.gz"
      sha256 "6a0f3641e9cce3a28a4195620a5a7f699aef6f7fe7bfcb2f94564263123c78f1"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
