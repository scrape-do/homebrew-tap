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
      url "https://github.com/scrape-do/sdo-cli/releases/download/v0.3.2/sdo_0.3.2_darwin_arm64.tar.gz"
      sha256 "15d10768352a2ad005626b2165e39b0d20282fcd631cf29cd3241e4a11f51a11"
    end
    on_intel do
      url "https://github.com/scrape-do/sdo-cli/releases/download/v0.3.2/sdo_0.3.2_darwin_amd64.tar.gz"
      sha256 "acebce6a51031cceae51a796635084fdeff6ce2a4de612fc7c87845d29f2e9e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scrape-do/sdo-cli/releases/download/v0.3.2/sdo_0.3.2_linux_arm64.tar.gz"
      sha256 "9f02a75d3f90500e77a8d05fad92b36a5597ec05adc89b3818e3dd50d4715f02"
    end
    on_intel do
      url "https://github.com/scrape-do/sdo-cli/releases/download/v0.3.2/sdo_0.3.2_linux_amd64.tar.gz"
      sha256 "3d4004eca3653e886f2541f0941ea0ce2792944b95e15f6fe4d58fc608fff414"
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
