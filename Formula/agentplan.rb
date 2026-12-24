class Agentplan < Formula
  desc "Persistent, visual planning workspace for any AI agent"
  homepage "https://github.com/bgokden/agentplan"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/bgokden/homebrew-tap/releases/download/agentplan-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "b8fc8b66caa053693dad5ba0adeed83d99cb329df33c20dafaea989a736d8595"
    sha256 cellar: :any_skip_relocation, sequoia:       "ecce43de2ad52603d076bf606b64cf531407ae3693753f3cd9819cff74443dd0"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "e81b15888c796648a85d89e33df31c0178860ea46392b1833324ad3837c24673"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "feb63583d91a9f88e49da2ac142ec0cf9ba0f5385faf2581a6567e749c904cbc"
  end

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
