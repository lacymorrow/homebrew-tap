# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.335"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.335/juno-cua-darwin-arm64.tar.gz"
      sha256 "3435f15611f37c8f5409dd08e33b60de959748ce8edb8d2a7bcc8152dc1935e8"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.335/juno-cua-darwin-x64.tar.gz"
      sha256 "6e4f1f9013f489ccab570a790e2a57a0ce3c60eb481b4440186e2c115f1968a8"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
