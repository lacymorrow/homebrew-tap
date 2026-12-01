# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.313"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.313/juno-cua-darwin-arm64.tar.gz"
      sha256 "89a3f81b1aa665f2c9327c20b636d4c8cb8134327adabd5a79c2b3ecbb9559df"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.313/juno-cua-darwin-x64.tar.gz"
      sha256 "5e231abbd86d57e404b23ae667411b45c1938aacc05e51c5e17dfa0a5145ee8a"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
