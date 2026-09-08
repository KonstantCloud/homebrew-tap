class Boombox < Formula
  desc "Complete Boombox developer kit and private runtime"
  homepage "https://boombox.konstant.cloud"
  version "0.14.12"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.12/boombox-aarch64-apple-darwin.tar.gz"
      sha256 "d0999b4338f22df0f2f1f30003e8465ec6fecb760d19672d72b9a94c428e0c7b"
    end
    on_intel do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.12/boombox-x86_64-apple-darwin.tar.gz"
      sha256 "99cffb387bd6d8f769d0b7e3c4c9a3ce33f72fdfc98a0794e053a73d0d372367"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.12/boombox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c9f8304e2f474238ceda94ab2d1444969429e595e82808b542fec7f32adf9adb"
    end
    on_intel do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.12/boombox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "efd8e8f8c18ddf70046cbd62b2866a4a0993fb7f461276005461c51e7f2e3e7c"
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
