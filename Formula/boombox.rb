class Boombox < Formula
  desc "Complete Boombox developer kit and private runtime"
  homepage "https://boombox.konstant.cloud"
  version "0.14.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.14/boombox-aarch64-apple-darwin.tar.gz"
      sha256 "a78dcad591866bd935e2a82b9bf5b60912962b0d09bd8017cc865b4b03045208"
    end
    on_intel do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.14/boombox-x86_64-apple-darwin.tar.gz"
      sha256 "aa4543a0f1506d7a773fb8a1ceddb14647fad8c4a109e5a81343618afc1249ad"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.14/boombox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ca5b81ed6a0fd6462deb60685a8c8083449464ef6e5e555d9da983656c54c50"
    end
    on_intel do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.14/boombox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ee769cd7ce79fa0db97ce82e82e848e1e8892af42ec9c9b626de7ea3c723ccbf"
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
