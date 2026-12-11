class Looper < Formula
  desc "CLI tool that plays a song on loop with a ratatui TUI and FFT visualizer"
  homepage "https://github.com/program247365/looper"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/program247365/looper/releases/download/v0.18.0/looper-aarch64-apple-darwin.tar.gz"
      sha256 "7efe049f1cb169e9dd17f3e94fe6e9871c33135cab16d00ba00fc06b230ff4e1"
    end
  end

  depends_on "ffmpeg"
  depends_on "yt-dlp"

  head do
    url "https://github.com/program247365/looper.git", branch: "main"
    depends_on "rust" => :build
  end

  # looper runs from inside Looper.app so macOS Now Playing (and Raycast's Now
  # Playing widget) see a real app. bin/looper must exec into the bundle — a
  # symlink would leave the process outside it — hence write_exec_script.
  def install
    if build.head?
      system "cargo", "build", "--release", "--locked"
      system "bash", "scripts/bundle-app.sh", "target/release/looper", buildpath, version.to_s
    end
    prefix.install "Looper.app"
    bin.write_exec_script prefix/"Looper.app/Contents/MacOS/looper"
  end

  test do
    assert_match "looper", shell_output("#{bin}/looper --help 2>&1")
  end
end
