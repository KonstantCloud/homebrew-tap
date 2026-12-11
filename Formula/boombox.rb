class Boombox < Formula
  desc "Complete Boombox developer kit and private runtime"
  homepage "https://boombox.konstant.cloud"
  version "0.14.19"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.19/boombox-aarch64-apple-darwin.tar.gz"
      sha256 "d01e6ad0742c7e398be05e29bdc3c5f3f36f55901bba7a2f10029ea318303416"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.19/boombox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b69e388d76c1c66b4a1187d10d162178489a02e71b8d5326af753817e0480ec"
    end
    on_intel do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.19/boombox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "87da017a04a0f62f75ab2108167f716d11ee2e08ea7f1ded6ee171da1228e08f"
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
