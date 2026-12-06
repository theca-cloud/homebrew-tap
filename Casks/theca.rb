cask "theca" do
  arch arm: "arm64", intel: "x86_64"

  version "1.6.2"
  sha256 arm:   "943b3188f848eb2d010f3a60a3433008eb95b4b132d1e1a7119d4a2858516028",
         intel: "d9fc759bf8a74f98516c874b534ba22c8ae1cdaf70b9ae30ce421a2e618c20b0"

  url "https://github.com/theca-cloud/computer/releases/download/#{version}/theca-#{version}-macos-#{arch}.dmg"
  name "Theca"
  desc "Folders kept identical to Theca libraries, or libraries as drives"
  homepage "https://theca.rs/computer"

  # The app updates itself.
  auto_updates true
  depends_on macos: :ventura

  app "Theca.app"
  # `theca` on the PATH: the app's own, a Mac has no other CLI.
  binary "#{appdir}/Theca.app/Contents/MacOS/theca"
end
