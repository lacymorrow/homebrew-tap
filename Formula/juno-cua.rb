# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.323"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.323/juno-cua-darwin-arm64.tar.gz"
      sha256 "efa3d37a25ee598aee2293bbe9f3145fa3f348c578fcb342220aeb0e83637976"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.323/juno-cua-darwin-x64.tar.gz"
      sha256 "557cd85482c93ef0cecea00528ee496bfe3222b2fe14c6b2607a9d313c0557f1"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
