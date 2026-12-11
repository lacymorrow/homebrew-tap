# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.344"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.344/juno-cua-darwin-arm64.tar.gz"
      sha256 "70afabaf5cca06c98197489572b2c01f12c85ea98e0e4666559d6dee2e7d67f1"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.344/juno-cua-darwin-x64.tar.gz"
      sha256 "50325346c2f5a131cb4cd88a89b95d5377aa6f6ff078470f4090a98d0ea35fac"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
