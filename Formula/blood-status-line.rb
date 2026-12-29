class BloodStatusLine < Formula
  desc "Show context usage, Git changes and rate limits in Claude Code and Codex CLI"
  homepage "https://github.com/danibram/blood-status-line"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danibram/blood-status-line/releases/download/v0.1.0/blood-status-line-0.1.0-macos-arm64.tar.gz"
      sha256 "85b0943bcc9a41b279558089b51c3559a6a2dbf9c5fa2379a6b7e9d25318744f"
    end

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/danibram/blood-status-line/releases/download/v0.1.0/blood-status-line-0.1.0-linux-arm64.tar.gz"
      sha256 "6b1b3408e868f75a4e138677010d2478c640c5a974111fed3672543aaf8e5fee"
    end

    on_intel do
      url "https://github.com/danibram/blood-status-line/releases/download/v0.1.0/blood-status-line-0.1.0-linux-x86_64.tar.gz"
      sha256 "e99543c53cf3a6a644a289c19e4fe5f8f9b83c82d8c8fc29aca6e56728b17eeb"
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
