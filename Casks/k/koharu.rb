cask "koharu" do
  version "0.116.3"
  sha256 "d37262d204e869fb25a6089781f5e61b2bf3e5d4c0dea1d1a98e9118e6b610ff"

  url "https://github.com/koharu-rs/koharu/releases/download/#{version}/Koharu_#{version}_aarch64.dmg"
  name "Koharu"
  desc "ML-powered manga translator"
  homepage "https://koharu.rs/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Koharu.app"

  uninstall quit: "Koharu"

  zap trash: [
    "~/Library/Application Support/Koharu",
    "~/Library/Caches/Koharu",
    "~/Library/Logs/Koharu",
    "~/Library/WebKit/Koharu",
  ]
end
