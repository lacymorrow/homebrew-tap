# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.326"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.326/juno-cua-darwin-arm64.tar.gz"
      sha256 "d7a7e0e6a7b36ebea8847dd4d6d959e183648dd2dd96bfa17d7ba6ea2e7a4f60"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.326/juno-cua-darwin-x64.tar.gz"
      sha256 "66eff5e2e4bf60b7638e3b3d92497c3756c8d6414d40355fc4dbcba700f0e8aa"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
