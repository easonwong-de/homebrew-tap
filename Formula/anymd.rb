class Anymd < Formula
  desc "Convert any file into clean Markdown for AI agents"
  homepage "https://github.com/SylphxAI/anymd"
  version "8.6.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/SylphxAI/anymd/releases/download/v#{version}/anymd-darwin-arm64.tar.gz"
      sha256 "28ec8dc5e711ee73fe42c670d4541b7626732d9e91cd98b154591cf6e28a71fc"
    end
    on_intel do
      url "https://github.com/SylphxAI/anymd/releases/download/v#{version}/anymd-darwin-x64.tar.gz"
      sha256 "718c082dad0bb37f7d208afe4b78129c646c79eab36373f822aa5be1ce28e492"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SylphxAI/anymd/releases/download/v#{version}/anymd-linux-arm64-gnu.tar.gz"
      sha256 "36ccf54f88e231073b365b19683092368897a4c0f8d07592a483fb1515ca59d2"
    end
    on_intel do
      url "https://github.com/SylphxAI/anymd/releases/download/v#{version}/anymd-linux-x64-gnu.tar.gz"
      sha256 "8226da53a9f23997083e5abb752ce7a47c57b09099f067ed42e1627033250af6"
    end
  end

  def install
    bin.install "anymd"
  end

  test do
    assert_match "anymd #{version}", shell_output("#{bin}/anymd version")
  end
end
