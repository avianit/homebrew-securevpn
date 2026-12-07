# Secure VPN for Mac. scripts/release.sh fills in the version, the build and the disk
# image's checksum with every release, in the tap's Casks/secure-vpn.rb.
cask "secure-vpn" do
  version "2.2.0,39"
  sha256 "4121d737995ef01d531d0c5dcf958d9fbf1ed9358cfa3d18be6731f7d03e1693"

  url "https://securevpn.io/download/mac/SecureVPN-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Secure VPN"
  desc "VPN client"
  homepage "https://securevpn.io/"

  livecheck do
    url "https://securevpn.io/download/mac/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :ventura

  app "Secure VPN.app"
  binary "#{appdir}/Secure VPN.app/Contents/Helpers/securevpn"

  uninstall quit: "io.securevpn.mac"

  zap trash: [
    "~/Library/Application Scripts/io.securevpn.mac.widgets",
    "~/Library/Application Scripts/Q2D9P5UQ37.io.securevpn.mac",
    "~/Library/Application Support/io.securevpn.mac",
    "~/Library/Application Support/Secure VPN",
    "~/Library/Caches/io.securevpn.mac",
    "~/Library/Containers/io.securevpn.mac.widgets",
    "~/Library/Group Containers/Q2D9P5UQ37.io.securevpn.mac",
    "~/Library/HTTPStorages/io.securevpn.mac",
    "~/Library/HTTPStorages/io.securevpn.mac.binarycookies",
    "~/Library/Preferences/io.securevpn.mac.demo.plist",
    "~/Library/Preferences/io.securevpn.mac.plist",
    "~/Library/Saved Application State/io.securevpn.mac.savedState",
    "~/Library/WebKit/io.securevpn.mac",
  ]
end
