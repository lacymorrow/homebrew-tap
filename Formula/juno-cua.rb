# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.346"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.346/juno-cua-darwin-arm64.tar.gz"
      sha256 "ca586f6ce3e22a0c00ffd4e0c9505dcb7ee4c164ee3979c696fc7b4831ec33cd"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.346/juno-cua-darwin-x64.tar.gz"
      sha256 "689c503be84975e02a0c0cd72e399907c47138dddeaa485e970ba7128a49ce91"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
