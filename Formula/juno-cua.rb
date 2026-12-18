# typed: false
# frozen_string_literal: true

class JunoCua < Formula
  desc "Headless computer use agent — screenshot, click, type, scroll from the CLI"
  homepage "https://github.com/lacymorrow/juno"
  version "0.8.352"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.352/juno-cua-darwin-arm64.tar.gz"
      sha256 "eaf93b358cb4883d8693f469797c67f2e8b277e801781c967fcc0f048f54cc43"

      def install
        bin.install "juno-cua"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/lacymorrow/juno/releases/download/cua-v0.8.352/juno-cua-darwin-x64.tar.gz"
      sha256 "18df831ce94e04823f2fc9c398a367f1015ac1a0e421718ebc0b381f087ae810"

      def install
        bin.install "juno-cua"
      end
    end
  end

  test do
    assert_match "Computer Use Agent", shell_output("#{bin}/juno-cua capabilities")
  end
end
