class BloodStatusLine < Formula
  desc "Show context usage, Git changes and rate limits in Claude Code and Codex CLI"
  homepage "https://github.com/danibram/blood-status-line"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danibram/blood-status-line/releases/download/v0.1.1/blood-status-line-0.1.1-macos-arm64.tar.gz"
      sha256 "02ce5fe0037182aa5ef99fbc7e1ed39df0a3c03c0a01c07d8243cb514886ece4"
    end

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/danibram/blood-status-line/releases/download/v0.1.1/blood-status-line-0.1.1-linux-arm64.tar.gz"
      sha256 "03caa05d5749d808c1ceaa1b8e03ddf19fe4819164668e7e47a8aea4bfdcdb24"
    end

    on_intel do
      url "https://github.com/danibram/blood-status-line/releases/download/v0.1.1/blood-status-line-0.1.1-linux-x86_64.tar.gz"
      sha256 "ee76d1f5c217cdec46232f7378b3e69cd87fb73cdad15bdcb9ad006b9ea4dd09"
    end
  end

  def install
    bin.install "blood-status-line"
    doc.install "licenses"
  end

  test do
    input = '{"context_window":{"used_percentage":42},"rate_limits":{"five_hour":{"used_percentage":12}}}'
    line = pipe_output("#{bin}/blood-status-line --claude", input, 0)
    assert_match "42%", line
    assert_match "12%", line
  end
end
