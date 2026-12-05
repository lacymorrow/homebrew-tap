# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.333"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.333/juno-cua-darwin-arm64.tar.gz"
      sha256 "191466f0066635ab4f145b340779cb8e7a2e15246e79cfbee97af1ffd33fdfd0"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.333/juno-cua-darwin-x64.tar.gz"
      sha256 "07e84ed3fac13f20f75648ae61794ce4663afa46f846e106e680d209d2c96fbc"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
