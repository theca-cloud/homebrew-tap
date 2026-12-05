cask "theca" do
  arch arm: "arm64", intel: "x86_64"

  version "1.6.1"
  sha256 arm:   "776ba2474cda4f8aa09854678f1edd73d0e8292b28ce3be71b1f6ed29656574c",
         intel: "8e5df2e17295fc46a2dba84a14883443f3d3c47d1c126bef2728ef1a749618e2"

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
