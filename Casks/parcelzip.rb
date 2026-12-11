cask "parcelzip" do
  version "1.5.3"
  sha256 "5364e631e14cbf1a78c88197e9f87c0ef686c5cb4708c6be3dcdc13191d56651"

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
    ParcelZip is ad-hoc signed and not notarized by Apple. Homebrew keeps the
    macOS quarantine check in place, so macOS may block the first launch.
    If you trust this build, you can remove the quarantine flag yourself:
      xattr -dr com.apple.quarantine #{appdir}/ParcelZip.app
  EOS
end
