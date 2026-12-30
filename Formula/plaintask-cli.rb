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
    assert_match version.to_s, shell_output("#{bin}/plaintask --version")
    assert_path_exists bin/"plaintask-mcp"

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
    assert_match "Brew check", shell_output("#{bin}/plaintask --folder #{testpath} view inbox --json")
  end
end
