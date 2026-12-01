# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.312"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.312/juno-cua-darwin-arm64.tar.gz"
      sha256 "1e8996ce687b4ae6e53755ab71cf8d46b34472f08759dc70e11a34c8a8abb9f5"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.312/juno-cua-darwin-x64.tar.gz"
      sha256 "b2df025d512f4085bcb6681250855f49205faa81b27c24d85460d6458e962963"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
