# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.337"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.337/juno-cua-darwin-arm64.tar.gz"
      sha256 "ab85318bc24ec7d9bffc051a500870e18c66d800288d416e1879e568888bd81f"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.337/juno-cua-darwin-x64.tar.gz"
      sha256 "d70c99b5024e350e0c80fe4665f03ae72c765eaf298755cde8f6c9bbe19f57e2"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
