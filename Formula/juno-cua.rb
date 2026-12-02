# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.320"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.320/juno-cua-darwin-arm64.tar.gz"
      sha256 "131c78b8880788968ad8c05201a7f8388faaf2a9936c65ce0067eef47b5a53dd"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.320/juno-cua-darwin-x64.tar.gz"
      sha256 "433b6b139e343e779651782cab60ae12d77267936ae56d840787246d6909edb8"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
