cask "theca" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.1"
  sha256 arm:   "3b33e900741af7923eba0c1c10fe43b901e05f48eda3dad359bf2ecc8595498e",
         intel: "32c31c748a7fe5359402f0d6fd5b60dc4220ba1543e2c348e522d8e7af3b51db"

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
