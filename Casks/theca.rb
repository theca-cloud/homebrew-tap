cask "theca" do
  arch arm: "arm64", intel: "x86_64"

  version "1.4.0"
  sha256 arm:   "77f1ca242db4c8aad732c2fc2daead8d9d182b9917c5f8794296c8de7091f620",
         intel: "3506877f0d914d937153a19a0a133db9c91a9dcf264ecc0a346e3e275dc90e8c"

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
