# Qwiqen - Test Enforcement System
# Homebrew Formula for installing qwiqen
#
# Development install: brew install --HEAD devaloi/tap/qwiqen
# Production install:  brew install devaloi/tap/qwiqen

class Qwiqen < Formula
  desc "Tamper-proof test enforcement system for Go, Node, Python, Rust projects"
  homepage "https://github.com/devaloi/qwiqen"
  license "MIT"
  head "https://github.com/devaloi/qwiqen.git", branch: "main"

  # For stable releases (update when releasing)
  # url "https://github.com/devaloi/qwiqen/archive/refs/tags/v1.0.0.tar.gz"
  # sha256 "..."
  version "0.1.0"

  depends_on "go" => :build
  depends_on "direnv" => :recommended

  def install
    # Build the Go binary
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags), "-o", bin/"qwiqen", "./cmd/qwiqen"
  end

  def caveats
    <<~EOS
      Qwiqen has been installed!

      To enable test command blocking, install direnv:
        brew install direnv

      Add to your ~/.zshrc or ~/.bashrc:
        eval "$(direnv hook zsh)"   # for zsh
        eval "$(direnv hook bash)"  # for bash

      Initialize a project:
        cd /path/to/your/project
        qwiqen init --language=go --name=myproject

      Run tests:
        qwiqen run

      Direct test commands (go test, npm test, etc.) will be BLOCKED
      in qwiqen-protected projects.
    EOS
  end

  test do
    # Test version output
    assert_match "qwiqen", shell_output("#{bin}/qwiqen version")

    # Test help output
    assert_match "usage", shell_output("#{bin}/qwiqen help").downcase
  end
end
