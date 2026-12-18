# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.353"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.353/juno-cua-darwin-arm64.tar.gz"
      sha256 "9180137ae4ed5973a09c7c36087e0e58c5cbafaf63c0ac95b0cf3f14dd281e23"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.353/juno-cua-darwin-x64.tar.gz"
      sha256 "4f44dcc7dbc4432043dd48f498750a00178c1cde285071dccc29b687c27cfe32"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
