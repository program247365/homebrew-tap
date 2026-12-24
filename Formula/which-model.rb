class WhichModel < Formula
  desc "Which AI coding model is best right now, and are your tools using it?"
  homepage "https://github.com/program247365/which-model"
  url "https://github.com/program247365/which-model/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "51b8460543b5e86d09f18295384e70289bbe8883e9f581441f25bec980a33982"
  license "MIT"
  head "https://github.com/program247365/which-model.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      Refresh every 6 hours, with notifications (macOS):
        which-model schedule install
      Teach Claude Code and Codex to use it:
        which-model skill install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/which-model --version")
    ENV["WHICH_MODEL_CACHE_DIR"] = testpath/"cache"
    assert_match "no data yet", shell_output("#{bin}/which-model doctor --offline 2>&1", 2)
  end
end
