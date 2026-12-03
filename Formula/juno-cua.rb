# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.324"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.324/juno-cua-darwin-arm64.tar.gz"
      sha256 "9aa408086429af00143efe782972718ca5771648370ad7c5afacf8a317c0e687"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.324/juno-cua-darwin-x64.tar.gz"
      sha256 "db215a8b44596113702ae1ad37c8867f2e4969daa11f52ab5c7b182e814fdaba"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
