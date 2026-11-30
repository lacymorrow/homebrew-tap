# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.310"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.310/juno-cua-darwin-arm64.tar.gz"
      sha256 "1289cb88aec07dba031bfc9f94518b2026e9402be45843c764375a6f1b42d4de"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.310/juno-cua-darwin-x64.tar.gz"
      sha256 "92d80c682844ae0938531b1414612cc3632d3386d94df394556c03137d541079"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
