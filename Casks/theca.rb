cask "theca" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.0"
  sha256 arm:   "078119362bbdf7820f03064b28d21023ebc8193bfa8085ec08551e6cac8b4196",
         intel: "24ad382eb47a2d57f847db9802a125b070f89235224a46be1d4a9377207621ae"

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
