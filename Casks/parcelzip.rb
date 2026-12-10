cask "parcelzip" do
  version "1.5.0"
  sha256 "4887360d0e9a24fe3e96fdf4a6a0e66af8bdd211a30295d00b24db1d2f9264ac"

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
