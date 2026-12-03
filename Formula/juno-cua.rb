# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.325"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.325/juno-cua-darwin-arm64.tar.gz"
      sha256 "6b313c43c63a8eb1559cc1e1cbfbaaee09d67b22df68c1e70b5dbbe5ef445c72"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.325/juno-cua-darwin-x64.tar.gz"
      sha256 "79f6b12cd4f58d72f8d8181854441e59b63f9c31dd15385671d6d355d4870aea"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
