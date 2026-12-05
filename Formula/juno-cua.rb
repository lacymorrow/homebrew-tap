# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.336"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.336/juno-cua-darwin-arm64.tar.gz"
      sha256 "68eeb97fd305dbca18fd56ffb362b286f181cc7a56d2194428a5b452315031f8"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.336/juno-cua-darwin-x64.tar.gz"
      sha256 "904535fc5667d63a6b2049565d652ab9a49b20b5071f87eaf94e787c02821991"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
