cask "font-geist-gpt" do
  version "1.1.0"
  sha256 "cab8e6feff9d952c7c3d106853025914530983d7c20e8e267134c448e755e493"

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
