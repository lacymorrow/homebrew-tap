# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.315"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.315/juno-cua-darwin-arm64.tar.gz"
      sha256 "b431a1605710801097bb76cf59ba869e1876b99d1419d8a3828cad9bd95ec824"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.315/juno-cua-darwin-x64.tar.gz"
      sha256 "8ccc7b071bf107a1c3eac8bf7520883b9810da38ec302156e726c44d1c449e5e"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
