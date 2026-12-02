# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.317"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.317/juno-cua-darwin-arm64.tar.gz"
      sha256 "9d02d3a2dfe38f25f419da5d5a35bcc0af72ca9a2231c9476a80f4d0c532a706"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.317/juno-cua-darwin-x64.tar.gz"
      sha256 "9ed2a5650aaf745e7b33ebfe1b47ee7ffa7f7e9f9111a2ee1e76e7cca6842ee2"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
