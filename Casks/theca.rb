cask "theca" do
  arch arm: "arm64", intel: "x86_64"

  version "1.3.1"
  sha256 arm:   "ec7e140f39aa9f9d3e132386526afee1e6c73c0552fc8101f55c9d7155eaf70d",
         intel: "1ede8c28e33aa3b98dd5fac2ca9c6277c1a76284b7e69cdc53a8aa9d67051a97"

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
