# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.350"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.350/juno-cua-darwin-arm64.tar.gz"
      sha256 "e2c19c9753d9a9f4a26bf1ec9093df314f5826e57d7e257bdcd6aba2602896b8"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.350/juno-cua-darwin-x64.tar.gz"
      sha256 "631c37d27ccf32057cc2be0b88d3e78b92063fd8e129b96833754d5b7302effd"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
