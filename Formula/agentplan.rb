class Agentplan < Formula
  desc "Persistent, visual planning workspace for any AI agent"
  homepage "https://github.com/bgokden/agentplan"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/bgokden/agentplan/releases/download/v0.1.0/agentplan-aarch64-apple-darwin.tar.gz"
      sha256 "2926f1e3e89370af725160c30d959c9ad9b6fc6d0ebadb4dd6e511120c35f2b0"
    end
    on_intel do
      url "https://github.com/bgokden/agentplan/releases/download/v0.1.0/agentplan-x86_64-apple-darwin.tar.gz"
      sha256 "d64d9014e82df2d2815412cb89a7a3dde3db8a0433593b8d5b4eca69eed600ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bgokden/agentplan/releases/download/v0.1.0/agentplan-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "117b4f8e5027c05c986d46c9dbd29f4ca973b126e932267b03f05da050e6f6f3"
    end
    on_intel do
      url "https://github.com/bgokden/agentplan/releases/download/v0.1.0/agentplan-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d84f95f9a9f398d651e2a2416c6cb5fc0b94f92de1f31d9dbf8b7bc9cd6a83cf"
    end
  end

  def install
    bin.install "agentplan"
  end

  service do
    run [opt_bin/"agentplan", "start", "--no-open"]
    keep_alive successful_exit: false
    log_path var/"log/agentplan.log"
    error_log_path var/"log/agentplan.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentplan --version")
  end
end
