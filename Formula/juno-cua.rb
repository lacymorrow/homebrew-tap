# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.351"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.351/juno-cua-darwin-arm64.tar.gz"
      sha256 "e4f7e1374cd14e768eb9a7f23879838ce4c5246b21efd5a2ceed176c89accc17"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.351/juno-cua-darwin-x64.tar.gz"
      sha256 "2e0a921538317717114fe9c51adebe1a4f74705adc912a9c547338334b97ff91"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
