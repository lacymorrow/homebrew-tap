# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.347"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.347/juno-cua-darwin-arm64.tar.gz"
      sha256 "c163e92ebc31d3988081191e69d563e7d7b8bb6a352a4d37dcc36fb7beaf8484"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.347/juno-cua-darwin-x64.tar.gz"
      sha256 "9fd9c3278ea54ef6238346ee353f827118e5977d3f7a251ce0a8177779bd34b2"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
