# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.330"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.330/juno-cua-darwin-arm64.tar.gz"
      sha256 "2cde76c300c19243eb209e6c29c0bd62ccdd0cf374a635ce8993959f9c29b0ac"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.330/juno-cua-darwin-x64.tar.gz"
      sha256 "54ca7ed8e3916141c597a362ff48885e549bea993a2d3bca611b868bcf2f1f32"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
