class Xo < Formula
  desc "Local-first coding agent with built-in tools, powered by Ollama"
  homepage "https://github.com/bgokden/xo"
  url "https://github.com/bgokden/xo/archive/refs/tags/v0.1.4.tar.gz"
  sha256 "0988786be482abf938214ec2c75a9fe1047f0d927d9023b52d2bd844aceb0fea"
  license "MIT"

  depends_on "rust" => :build

  # The model that build.rs packs into the program, with the same versions as there.
  resource "weights" do
    url "https://huggingface.co/sentence-transformers/all-MiniLM-L6-v2/resolve/1110a243fdf4706b3f48f1d95db1a4f5529b4d41/model.safetensors"
    sha256 "53aa51172d142c89d9012cce15ae4d6cc0ca6895895114379cacb4fab128d9db"
  end

  resource "vocabulary" do
    url "https://huggingface.co/sentence-transformers/all-MiniLM-L6-v2/resolve/1110a243fdf4706b3f48f1d95db1a4f5529b4d41/vocab.txt"
    sha256 "07eced375cec144d27c900241f3e339478dec958f92fddbc551f295c992038a3"
  end

  def install
    resources.each { |r| r.stage(buildpath/"model") }
    ENV["XO_MODEL_DIR"] = buildpath/"model"
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      xo uses Ollama by default. If you do not have it yet:
        brew install ollama && brew services start ollama
        ollama pull qwen3:8b
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xo --version")
    # Without a server it has to say so. This needs no model and no internet.
    ENV["OLLAMA_HOST"] = "127.0.0.1:1"
    assert_match "cannot reach Ollama", shell_output("#{bin}/xo --list-models 2>&1", 1)
  end
end
