class Boombox < Formula
  desc "Complete Boombox developer kit and private runtime"
  homepage "https://boombox.konstant.cloud"
  version "0.14.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.15/boombox-aarch64-apple-darwin.tar.gz"
      sha256 "7e02297ed9eabfecb386f4ee3e8978d44a7488c2fcf40a55dafea9b7195950b8"
    end
    on_intel do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.15/boombox-x86_64-apple-darwin.tar.gz"
      sha256 "f5fdba42abdafee1468e52374090edeb74a4f1f18fbc34ddc8d94979d4df2320"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.15/boombox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0564fbcc16faa9dfe4506e3228e17c2560deed277d05bddb9af7d25b9425c37"
    end
    on_intel do
      url "https://github.com/KonstantCloud/boombox/releases/download/v0.14.15/boombox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f124e98b6709b7e96b4ba3c4622f03d15b2e6b7c9917aaacb21e77f12b35f7d6"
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
