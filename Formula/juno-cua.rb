# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.348"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.348/juno-cua-darwin-arm64.tar.gz"
      sha256 "694fc22b1cba88a504c4eac53eea4466a335cc1f18334739ec148722ee244dbd"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.348/juno-cua-darwin-x64.tar.gz"
      sha256 "efa8222c026a00ad6a895a97062b961153676a22931c9c0e25ab09b0c89dd52a"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
