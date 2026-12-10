class Sdo < Formula
  desc "Scrape.do command-line client, with a bundled MCP server"
  homepage "https://scrape.do"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/scrape-do/sdo-cli/releases/download/v0.4.0/sdo_0.4.0_darwin_arm64.tar.gz"
      sha256 "f55062a4fc9fba403ffbee6e14b4ddba81f622ddfb023fba28fef0531f091169"
    end
    on_intel do
      url "https://github.com/scrape-do/sdo-cli/releases/download/v0.4.0/sdo_0.4.0_darwin_amd64.tar.gz"
      sha256 "354628723e7378c3d8441dd5f360a93075f9df366f89550b1c16580ac337c906"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scrape-do/sdo-cli/releases/download/v0.4.0/sdo_0.4.0_linux_arm64.tar.gz"
      sha256 "26c2fafabe9c629817b8834566d4df376a47b9959a8f74f124400fe79d5af494"
    end
    on_intel do
      url "https://github.com/scrape-do/sdo-cli/releases/download/v0.4.0/sdo_0.4.0_linux_amd64.tar.gz"
      sha256 "e93f2a77a3d832a51eadad2e6ae80f5c549f815badd22e1d167d54efa7cb8abe"
    end
  end

  def install
    bin.install "sdo"
    generate_completions_from_executable(bin/"sdo", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sdo --version")
  end
end
