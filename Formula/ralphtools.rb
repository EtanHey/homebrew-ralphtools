# typed: false
# frozen_string_literal: true

class Ralphtools < Formula
  desc "Autonomous coding loop for executing PRD stories with AI models"
  homepage "https://github.com/EtanHey/ralphtools"
  url "https://github.com/EtanHey/ralphtools/archive/refs/heads/master.tar.gz"
  sha256 "7b22bfafbef8d16c07a7716f8ee57f26c08804c872bdb05327f3644245fc418c"
  version "1.5.0"
  license "MIT"

  depends_on "jq"

  def install
    # Install main script
    bin.install "ralph.zsh" => "ralph"

    # Install supporting files
    (share/"ralphtools").install Dir["skills/*"]
    (share/"ralphtools").install Dir["schemas/*"]
    (share/"ralphtools/scripts").install Dir["scripts/*"]

    # Install docs
    (share/"ralphtools/docs").install Dir["docs/*"]

    # Create config directory reference
    (etc/"ralphtools").mkpath
  end

  def post_install
    # Create user config directory if it doesn't exist
    config_dir = Pathname.new(Dir.home)/".config/ralphtools"
    config_dir.mkpath unless config_dir.exist?
  end

  def caveats
    <<~EOS
      To get started:
        ralph --help

      Configuration is stored in:
        ~/.config/ralphtools/config.json

      First run will prompt you to configure model settings.

      Required:
        Claude CLI: https://docs.anthropic.com/claude-code

      Recommended for secrets management:
        brew install 1password-cli

      Then run `ralph config` to set up 1Password integration.
    EOS
  end

  test do
    assert_match "ralphtools", shell_output("#{bin}/ralph --version")
  end
end
