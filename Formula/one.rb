# typed: false
# frozen_string_literal: true

class One < Formula
  desc "AI-native polyglot workspace CLI with zero-disk secrets and local dashboard"
  homepage "https://www.1cli.dev"
  version "0.1.28"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1cli-team/one-cli/releases/download/v0.1.28/one-cli_darwin_arm64.tar.gz"
      sha256 "188917fe7b6ce4de63a553d3ea93432b8c30f40a900cae3ee002fe271679a92f"
    end

    on_intel do
      url "https://github.com/1cli-team/one-cli/releases/download/v0.1.28/one-cli_darwin_amd64.tar.gz"
      sha256 "677df82bade84523c6fc457bbeae4680db502d95bc9802ebb2c1228c71d0e41d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/1cli-team/one-cli/releases/download/v0.1.28/one-cli_linux_arm64.tar.gz"
      sha256 "f91c7f6c50e1992dd47c35dafc4dde84c39f12efcc08f59cbbaebf54681d4d4d"
    end

    on_intel do
      url "https://github.com/1cli-team/one-cli/releases/download/v0.1.28/one-cli_linux_amd64.tar.gz"
      sha256 "db22025184986f1dc571726bafe6d397badaa0b5bc6ce1db235ef88e39bf4566"
    end
  end

  def install
    bin.install "one"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/one --version")
  end
end
