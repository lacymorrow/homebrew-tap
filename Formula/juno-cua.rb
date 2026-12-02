# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.322"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.322/juno-cua-darwin-arm64.tar.gz"
      sha256 "20644122d803313496ffb74605caec1c19961281053ab4928bb4c62091bf6702"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.322/juno-cua-darwin-x64.tar.gz"
      sha256 "e226eebc08c0d4baff34589443c6f5a117ebd656d8ed35376a6a929b4f751f06"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
