class Memo < Formula
  desc "Search your markdown by meaning, from your terminal or your AI agent"
  homepage "https://github.com/alexmx/memo"
  url "https://github.com/alexmx/memo/releases/download/v0.0.0/memo-0.0.0-macos.zip"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "MIT"

  depends_on macos: :sequoia

  def install
    bin.install "memo"
  end

  def caveats
    <<~EOS
      Index a folder of markdown into a collection, then search it:

        memo add notes ~/notes
        memo search "how long does the loaf stay in the oven"

      The first run downloads the embedding model (about 125 MB, once).
      To serve the index to AI tools over MCP, see `memo mcp --setup`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/memo --version").strip
  end
end
