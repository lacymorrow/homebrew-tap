# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.343"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.343/juno-cua-darwin-arm64.tar.gz"
      sha256 "40c3bebdefc134d8ee18744fd653fad460868f29e86913d7997e701d708ef265"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.343/juno-cua-darwin-x64.tar.gz"
      sha256 "6423fc898ede6f42d09799e25c719e89a5b93108dc815ef04c51ae7ba58c487b"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
