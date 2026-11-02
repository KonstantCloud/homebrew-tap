class Boombox < Formula
  desc "Complete Boombox developer kit and private runtime"
  homepage "https://boombox.konstant.cloud"
  version "0.14.17"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.17/boombox-aarch64-apple-darwin.tar.gz"
      sha256 "7145367c8d9bd514a502cf4ba70d8d792a2fc68e22f66a9b3341b4bb11a67177"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.17/boombox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a37171aee1876799485687fbeb6a26f2145326ddcf15a76d10822bd1cebebd6"
    end
    on_intel do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.17/boombox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c8a784052e93e80ac1945a27598735ae8cbdd62f6db40851ba50b19c86bb2034"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"boombox"
  end

  test do
    ENV["PATH"] = "/usr/bin:/bin"
    assert_equal version.to_s, shell_output("#{bin}/boombox --version").strip
    mkdir "fresh-project" do
      system bin/"boombox", "project", "init", ".", "--client", "claude", "--client", "codex"
      assert_path_exists testpath/"fresh-project/.mcp.json"
      assert_path_exists testpath/"fresh-project/.codex/config.toml"
    end
    fixture = libexec/"libexec/boombox/fixtures/subject-runtime"
    cp_r fixture, testpath/"subject-runtime"
    system bin/"boombox", "job", "run-local", testpath/"subject-runtime/job.json", "--input", testpath/"subject-runtime/input.json"
  end
end
