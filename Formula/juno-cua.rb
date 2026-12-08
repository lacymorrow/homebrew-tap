# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.342"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.342/juno-cua-darwin-arm64.tar.gz"
      sha256 "134ece2a768670479f962def8766790844364a7d39fd5b18b679d385968c6d45"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.342/juno-cua-darwin-x64.tar.gz"
      sha256 "7466370f97729a4e73aa8d7cdb70c529ecbd834f837ef16ad824c118606186d8"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
