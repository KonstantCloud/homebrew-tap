class Boombox < Formula
  desc "Complete Boombox developer kit and private runtime"
  homepage "https://boombox.konstant.cloud"
  version "0.14.18"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.18/boombox-aarch64-apple-darwin.tar.gz"
      sha256 "3de140e316c250fb3dd2595c2bd905469f8749f75f7fb348e1e2430f5ccdf753"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.18/boombox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "23f74fe59e9ee4665eda2696433dbc00bd14bb896fc5325faa760662fb9065de"
    end
    on_intel do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.18/boombox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a707bea92103656e058e70f209f136efa0b9d306d2d4f46ee8b8d246c5986ed7"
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
