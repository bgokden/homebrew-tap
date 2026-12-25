class Agentplan < Formula
  desc "Persistent, visual planning workspace for any AI agent"
  homepage "https://github.com/bgokden/agentplan"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/bgokden/homebrew-tap/releases/download/agentplan-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "96c0abc382cd5de86920044d69f08647a84e4af65304226728d0b45a1c6265d0"
    sha256 cellar: :any_skip_relocation, sequoia:       "5aff621ed766b064066a8dff575d81fb90dbc5bc7c8631efae1bf182c5ef3dd1"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "dfd9b3769c21bed7504b92db4f7d2254741fa7993a67694f3d655fc0bc08cbb5"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "59c985fdfec9014f817a82397da8d7f861f808d6f2f7d28449ae18612d11e6cb"
  end

  on_macos do
    on_arm do
      url "https://github.com/bgokden/agentplan/releases/download/v0.1.1/agentplan-aarch64-apple-darwin.tar.gz"
      sha256 "8e89c485c2e02620180ea132ea81051543f9e9d5a750d1be33299f3ad3a01ca9"
    end
    on_intel do
      url "https://github.com/bgokden/agentplan/releases/download/v0.1.1/agentplan-x86_64-apple-darwin.tar.gz"
      sha256 "eea18b5b012f67a391c877d896ed568a4dbd12d6e1e5751a782d42693441b5f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bgokden/agentplan/releases/download/v0.1.1/agentplan-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7bcf891095099f72b5cb663670b678ae66b45f2259c25a6967ed7663fd543691"
    end
    on_intel do
      url "https://github.com/bgokden/agentplan/releases/download/v0.1.1/agentplan-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "deadd96702b20ae2cffb594f5407597a47d25d65684949005632832037754f68"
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
