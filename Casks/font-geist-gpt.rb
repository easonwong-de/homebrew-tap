cask "font-geist-gpt" do
  version "1.0.0"
  sha256 "6d45c801d1cd278bc2c9f33f1f2c9be5734dc6eab1dc6cad1ad7afe076f2d856"

  url "https://github.com/easonwong-de/Geist-GPT/releases/download/v#{version}/GeistGPT-Regular.ttf"
  name "Geist GPT"
  desc "Font that suggests what comes next as you type"
  homepage "https://github.com/easonwong-de/Geist-GPT"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "GeistGPT-Regular.ttf"

  zap :not_required
end
