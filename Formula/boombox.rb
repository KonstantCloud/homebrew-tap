class Boombox < Formula
  desc "Complete Boombox developer kit and private runtime"
  homepage "https://boombox.konstant.cloud"
  version "0.14.13"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.13/boombox-aarch64-apple-darwin.tar.gz"
      sha256 "866790e6f61853b1873d473b9e2a69c1bec02a346c40fab61af8ba6aabddb3a1"
    end
    on_intel do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.13/boombox-x86_64-apple-darwin.tar.gz"
      sha256 "1e647d370ad01151d943d3125ba4f93a7486b790625552acecf12d7ca928749e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.13/boombox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dcdf16d8d292ff5cf7b3bcdd2ea95fae0843284e78bde21b32602d0b16bde789"
    end
    on_intel do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.13/boombox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "27fdf8f89c35e8c03cba50eefbd1e94a5831f66ded851f15fe00dd40f1f9cba2"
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
