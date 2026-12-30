class PlaintaskCli < Formula
  desc "Command-line tool and MCP server for managing tasks in Markdown files"
  homepage "https://plaintask.app/"
  url "https://github.com/airshiplabs/plaintask/releases/download/cli-v0.8.0/plaintask-0.8.0.tgz"
  sha256 "669a0e8b5927999f74f5beb4af19d85f8144e1e6fac0b021a12e865ffe606799"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    cli = (bin/"plaintask").to_s.shellescape
    assert_match version.to_s, shell_output("#{cli} --version")
    assert_path_exists bin/"plaintask-mcp"
    request = { jsonrpc: "2.0", id: 1, method: "initialize", params: { protocolVersion: "2025-06-18" } }
    response = pipe_output((bin/"plaintask-mcp").to_s.shellescape, "#{request.to_json}\n", 0)
    server = JSON.parse(response).fetch("result").fetch("serverInfo")
    assert_equal "plaintask", server.fetch("name")
    assert_equal version.to_s, server.fetch("version")

    # The CLI uses the account database for locks. Keep them inside Homebrew's test home.
    (testpath/"test-home.cjs").write <<~JS
      const os = require("node:os");
      const userInfo = os.userInfo;
      os.userInfo = (...args) => ({ ...userInfo(...args), homedir: process.env.HOME });
      require("node:module").syncBuiltinESMExports();
    JS
    ENV["NODE_OPTIONS"] = "--require=./test-home.cjs"
    system bin/"plaintask", "--folder", testpath, "capture", "Brew check"
    assert_equal 1, testpath.glob(".config/plaintask/locks/*/write.lock").length
    assert_match "Brew check", shell_output("#{cli} --folder #{testpath.to_s.shellescape} view inbox --json")
  end
end
