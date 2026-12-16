class Llm2zeta < Formula
  desc "Bridge Zed Edit Predictions to modern LLM wire protocols"
  homepage "https://github.com/zzqDeco/llm2zeta"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zzqDeco/llm2zeta/releases/download/v0.2.0/llm2zeta-v0.2.0-darwin-arm64"
      sha256 "5113f436d09d5ff6a1880e0e71d4733be9687f35b26dbf4bef4104e586f3f569"
    end

    on_intel do
      url "https://github.com/zzqDeco/llm2zeta/releases/download/v0.2.0/llm2zeta-v0.2.0-darwin-amd64"
      sha256 "1195ad7a2d90ed350dbe88b98dd905765358ad516b0ab58bc8bcb0d9f08553a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zzqDeco/llm2zeta/releases/download/v0.2.0/llm2zeta-v0.2.0-linux-arm64"
      sha256 "98c805499b258b51eed816bab399d8a9def5bbfc955e9506c5aafddc52c81825"
    end

    on_intel do
      url "https://github.com/zzqDeco/llm2zeta/releases/download/v0.2.0/llm2zeta-v0.2.0-linux-amd64"
      sha256 "f591d456b456466f2570ba592a6e737a219ff72d3870bbcc5a3a96b0e6b0033b"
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
