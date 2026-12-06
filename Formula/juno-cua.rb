# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.340"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.340/juno-cua-darwin-arm64.tar.gz"
      sha256 "113ac3875e4db8f8686d1b585489a901dab71a709cedef709623321a1cdfd690"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.340/juno-cua-darwin-x64.tar.gz"
      sha256 "39cabfd6e17182aa4f2c292b7fd6c409c45f07d2edd2be76b63652cfc8b90da6"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
