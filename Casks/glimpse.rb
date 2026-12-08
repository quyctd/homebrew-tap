cask "glimpse" do
  version "1.0.0"
  sha256 "0487a67259e177562901b55eedf44b3a60c22e11be400b542bc2a4ab5592c4d4"

  url "https://glimpse.quyctd.dev/download/Glimpse-#{version}.dmg"
  name "Glimpse"
  desc "Quick Look previews for 450+ file types"
  homepage "https://glimpse.quyctd.dev/"

  livecheck do
    url "https://glimpse.quyctd.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Glimpse.app"

  zap trash: [
    "~/Library/Application Support/Glimpse",
    "~/Library/Caches/app.glimpse.Glimpse",
    "~/Library/Containers/app.glimpse.Glimpse.*",
    "~/Library/Preferences/app.glimpse.Glimpse.plist",
    "~/Library/WebKit/app.glimpse.Glimpse",
  ]
end
