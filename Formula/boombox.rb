class Boombox < Formula
  desc "Complete Boombox developer kit and private runtime"
  homepage "https://boombox.konstant.cloud"
  version "0.14.16"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.16/boombox-aarch64-apple-darwin.tar.gz"
      sha256 "52d17f4ae69fd517c372eafb670fe51cc76d18777404610935869a70980b5822"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.16/boombox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cea0468127b0eab927e7edbd41db77faf14fb0d6e3625c6b54193d79536f5e73"
    end
    on_intel do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.16/boombox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8dee63040f179f0b1de649fd75a0b5eb62c22417137e20d3789f17ea7845e106"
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
