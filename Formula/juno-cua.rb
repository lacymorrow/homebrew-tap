# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.314"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.314/juno-cua-darwin-arm64.tar.gz"
      sha256 "13e5accf3b7d35e57265e60816ffc64b79f7f7acee839f5b547fd3d43622c11c"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.314/juno-cua-darwin-x64.tar.gz"
      sha256 "62d1cd7f28d36d19527fa8326e2c8f22c0b1adc446330f05d0d477216c6a3268"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
