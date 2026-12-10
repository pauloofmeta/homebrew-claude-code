cask "claude-code" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2.1.341"
  sha256 arm:          "d8764aa714ef64a5b11dfc56015586a1c93f9d013444c721a86d9bc8b1fbebcd",
         x86_64:       "d2977486f82fc6ae92767a0858195e8cac62b68f21d83824f79ede195cd22f33",
         arm64_linux:  "b406fb810df10643416b6699bcab0c64a4bb6c7a766b5c09a591ae0f7d3f6b91",
         x86_64_linux: "7ed575937424744e244f16560d71438c1f4e77f3d1487b24d153d2750eb4baaa"

  url "https://storage.googleapis.com/claude-code-dist-86c565f3-f756-42ad-8dfa-d59b1c096819/claude-code-releases/#{version}/#{os}-#{arch}/claude"
  name "Claude Code"
  desc "Terminal-based AI coding assistant"
  homepage "https://claude.com/product/claude-code"

  livecheck do
    url "https://storage.googleapis.com/claude-code-dist-86c565f3-f756-42ad-8dfa-d59b1c096819/claude-code-releases/latest"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  binary "claude"

  zap trash: [
        "~/.cache/claude",
        "~/.claude.json*",
        "~/.config/claude",
        "~/.local/bin/claude",
        "~/.local/share/claude",
        "~/.local/state/claude",
        "~/Library/Caches/claude-cli-nodejs",
      ],
      rmdir: "~/.claude"
end
