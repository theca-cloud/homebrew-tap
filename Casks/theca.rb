cask "theca" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.0"
  sha256 arm:   "543103d332d83dffb0fb66a9adefb54c9f0b5dba48bb6d401d9b511f5d7afdf4",
         intel: "de160787a6188f8a8204266516b58b61ae1be39e06b145f62fa5633c50e5e89f"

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
