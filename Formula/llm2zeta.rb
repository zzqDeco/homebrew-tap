class Llm2zeta < Formula
  desc "Bridge Zed Edit Predictions to modern LLM wire protocols"
  homepage "https://github.com/zzqDeco/llm2zeta"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zzqDeco/llm2zeta/releases/download/v0.2.1/llm2zeta-v0.2.1-darwin-arm64"
      sha256 "65bb2cec4d8142f6120ab167019864e85d89c54497378cfb8f1058c9274df6d7"
    end

    on_intel do
      url "https://github.com/zzqDeco/llm2zeta/releases/download/v0.2.1/llm2zeta-v0.2.1-darwin-amd64"
      sha256 "894e5d1a3c19fff2da1147616dcc3d150f0fcc74644fad779bba77298a0791f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zzqDeco/llm2zeta/releases/download/v0.2.1/llm2zeta-v0.2.1-linux-arm64"
      sha256 "c8b3d9c3767e8ae644b017730d2c324df68c6bf1a26cd364ab9ca6e190b69fdc"
    end

    on_intel do
      url "https://github.com/zzqDeco/llm2zeta/releases/download/v0.2.1/llm2zeta-v0.2.1-linux-amd64"
      sha256 "7741e1fd7a1c9c0f901620137d506364f03612d3f2334d0098efaa1722661ca5"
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
