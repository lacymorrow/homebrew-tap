# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.338"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.338/juno-cua-darwin-arm64.tar.gz"
      sha256 "6eb69ef7392180b21386ebb51a711c3e8af11f3cd25ab52d968c745cf2718869"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.338/juno-cua-darwin-x64.tar.gz"
      sha256 "b950f353686ea5d9b0f5d117bd4a59331eb9feeb2f2a07aab61b8ca7f4b5aeda"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
