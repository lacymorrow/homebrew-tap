# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.307"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.307/juno-cua-darwin-arm64.tar.gz"
      sha256 "89a42a68fc887727cd671d7cd38bb0a469df46723ded405231768e147a0da3d4"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.307/juno-cua-darwin-x64.tar.gz"
      sha256 "c3c2bd9b681a8618eff57d97550bca87129901e988abbad6e594d90ae9f5250f"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
