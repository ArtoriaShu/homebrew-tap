cask "parcelzip" do
  version "1.5.5"
  sha256 "aaa3cb3bca5117bec6a37bc018d2ccb6c37128f9447c6711a451e8e42551a49a"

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
