# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.341"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.341/juno-cua-darwin-arm64.tar.gz"
      sha256 "0447fcdab09ee368f3a12672b3ee00e8261fceea162fc64b606189a0b105216f"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.341/juno-cua-darwin-x64.tar.gz"
      sha256 "fa6d44279a09aa1c1f194a6ebf952760956c5dcbd8eba4062b8a672b833fd2b4"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
