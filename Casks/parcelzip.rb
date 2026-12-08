cask "parcelzip" do
  version "1.3.8"
  sha256 "84e9fd9f8ddcbfefa9326ec9a68d783b367186120291ef8f247c3ceed64819a2"

  url "https://github.com/ArtoriaShu/ParcelZip/releases/download/v#{version}/ParcelZip-#{version}-arm64.dmg"
  name "ParcelZip"
  desc "Archive manager with nested archive browsing and file previews"
  homepage "https://github.com/ArtoriaShu/ParcelZip"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64, macos: :sonoma

  app "ParcelZip.app"

  caveats <<~EOS
    ParcelZip uses ad-hoc signing. If macOS blocks it on first launch, see the macOS note at:
      #{homepage}/releases/tag/v#{version}
  EOS
end
