class SdoMcp < Formula
  desc "Model Context Protocol server for the Scrape.do web scraping API"
  homepage "https://scrape.do"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/scrape-do/sdo-mcp/releases/download/v0.3.2/sdo-mcp_0.3.2_darwin_arm64.tar.gz"
      sha256 "2eb78f61c6431ebd1e9abf698e5c5298cc75f9625d7ebf82a305474107b01c58"
    end
    on_intel do
      url "https://github.com/scrape-do/sdo-mcp/releases/download/v0.3.2/sdo-mcp_0.3.2_darwin_amd64.tar.gz"
      sha256 "7c7147ad7e0db08ee86074eb6da0e0927eea447d81ecc3e515e09e0b7c41865e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/scrape-do/sdo-mcp/releases/download/v0.3.2/sdo-mcp_0.3.2_linux_arm64.tar.gz"
      sha256 "9f3f2274004790d2da945ad9795e4fa4c69e2466fd053d48eb6fe7c67b38fc56"
    end
    on_intel do
      url "https://github.com/scrape-do/sdo-mcp/releases/download/v0.3.2/sdo-mcp_0.3.2_linux_amd64.tar.gz"
      sha256 "ba2914db22f4381bdba6f3740522ef8969f27e92d6af63a2773d3c2e736cab2c"
    end
  end

  def install
    bin.install "sdo-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sdo-mcp version")
  end
end
