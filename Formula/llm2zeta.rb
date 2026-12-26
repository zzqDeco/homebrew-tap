class Llm2zeta < Formula
  desc "Bridge Zed Edit Predictions to modern LLM wire protocols"
  homepage "https://github.com/zzqDeco/llm2zeta"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zzqDeco/llm2zeta/releases/download/v0.3.0/llm2zeta-v0.3.0-darwin-arm64"
      sha256 "6ed42cf92d7f73ddd57606309a4224c227b8bfad40ff5e1a1adc7e7efccee0b7"
    end

    on_intel do
      url "https://github.com/zzqDeco/llm2zeta/releases/download/v0.3.0/llm2zeta-v0.3.0-darwin-amd64"
      sha256 "d5094ffa46223bf806e0fec9a6ddcd0fb28d41fb43dccfea7d8ebe4d1b8e6e98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zzqDeco/llm2zeta/releases/download/v0.3.0/llm2zeta-v0.3.0-linux-arm64"
      sha256 "dfb7bdaeb4971292bc3800efea94664093ff0e8c72c323fe027e37e6f7c9e437"
    end

    on_intel do
      url "https://github.com/zzqDeco/llm2zeta/releases/download/v0.3.0/llm2zeta-v0.3.0-linux-amd64"
      sha256 "b251c1f227491d0f86ec740d2047e64221d8677a3f45a4c9d136653909389757"
    end
  end

  def install
    binary = Dir["llm2zeta-*"].first
    odie "Expected llm2zeta binary in staged download" if binary.nil?

    bin.install binary => "llm2zeta"
  end

  def caveats
    <<~EOS
      Quick start:
        1. Generate a protocol-specific config:
           llm2zeta init --protocol messages --upstream-url https://api.example.com/v1/messages --model your-model
        2. Validate with a live synthetic probe:
           llm2zeta check --probe
        3. Install as a persistent background service and print Zed settings:
           llm2zeta service install
           llm2zeta zed-config
    EOS
  end

  test do
    assert_match "llm2zeta v#{version}", shell_output("#{bin}/llm2zeta version")
    output = shell_output("#{bin}/llm2zeta init --protocol messages --output -")
    assert_match "protocol: messages", output
  end
end
