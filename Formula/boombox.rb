class Boombox < Formula
  desc "Complete Boombox developer kit and private runtime"
  homepage "https://boombox.konstant.cloud"
  version "0.14.20"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.20/boombox-aarch64-apple-darwin.tar.gz"
      sha256 "086e954b2d4141e458159d64a5e54c9a963667bdf8725d38fc3b7ef9711fbd08"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.20/boombox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2c25b3328b7ee15f137b88661441bd4166c3d88ff8f21cfdfb3ae476c9d9688c"
    end
    on_intel do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.20/boombox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "125a39f62b433aa69d8dd88a307a3642f961a35dda0b93993b1bf753f5510186"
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
