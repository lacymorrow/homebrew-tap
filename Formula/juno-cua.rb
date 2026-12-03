# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.328"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.328/juno-cua-darwin-arm64.tar.gz"
      sha256 "9d5d9eab603333b4c6ba59fb481d67873c8dc932b7705a583fba773b432d3cb5"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.328/juno-cua-darwin-x64.tar.gz"
      sha256 "5d03794d1663902da503501ef0cac55f0a8141c4ee44f9cbbbb77d265c9626bb"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
