# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.319"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.319/juno-cua-darwin-arm64.tar.gz"
      sha256 "01a872c2da43741a53bcd2a93c452ebf092d9b88b913c20c829f563b46e8b689"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.319/juno-cua-darwin-x64.tar.gz"
      sha256 "24c1dfd854a4bb1f4bd4e02a658e9f1053640d73d5636473a7fb13e2862727ce"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
