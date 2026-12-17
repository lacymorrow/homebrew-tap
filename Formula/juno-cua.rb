# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.349"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.349/juno-cua-darwin-arm64.tar.gz"
      sha256 "be83310ce6cbca80cb115c22561c0c8cc204df31c7add6cf5e20ba8ee9c43091"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.349/juno-cua-darwin-x64.tar.gz"
      sha256 "f74e0408b5db08f0ea354f7950bb3dcef7c3096225db0e78fe1096a106dd1a75"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
