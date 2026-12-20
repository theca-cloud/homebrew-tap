cask "theca" do
  arch arm: "arm64", intel: "x86_64"

  version "1.7.0"
  sha256 arm:   "668457dee646da57c6ad35443a48c2a4daef276f6af0bccfd7cbc1374a8b87ac",
         intel: "31ea5b1f31a83a7090433152eca072761fb381ad54cb056cb85c7ec049efd0d8"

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
