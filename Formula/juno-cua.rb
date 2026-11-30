# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.309"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.309/juno-cua-darwin-arm64.tar.gz"
      sha256 "479c0ac9adb4b8ce38a12223884f99e9b55824a9f946539562d5453618e447f2"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.309/juno-cua-darwin-x64.tar.gz"
      sha256 "4c2a6e05ebd1a6cbe16116a125191a7ba5ee23f839795dd29f7130588c381616"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
