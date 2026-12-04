# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.331"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.331/juno-cua-darwin-arm64.tar.gz"
      sha256 "f07fcacee13ff6983e9362155f158838c3e619a21ad367bbb074f69b1b8a89c7"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.331/juno-cua-darwin-x64.tar.gz"
      sha256 "e0f0254ef1f6d3573706616fd23a3771e33fb0a4fc245917be6a1cf44e4b3818"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
