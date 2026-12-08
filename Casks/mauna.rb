cask "mauna" do
  version "0.11.3"
  sha256 "9ddf150ea1698df821ce59af4c7542c09df59b00a1994ca66e89fd20160715a0"

  url "https://updates.mauna.md/#{version}/Mauna_#{version}_universal.dmg"
  name "Mauna"
  desc "Notes app for plain Markdown files, with links, tasks and boards"
  homepage "https://mauna.md/"

  livecheck do
    url "https://updates.mauna.md/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Mauna.app"

  # The notes are the user's own folders and stay; this is the app's index, settings and logs.
  zap trash: [
    "~/Library/Application Support/md.mauna",
    "~/Library/Caches/md.mauna",
    "~/Library/Logs/md.mauna",
    "~/Library/Preferences/md.mauna.plist",
    "~/Library/Saved Application State/md.mauna.savedState",
    "~/Library/WebKit/md.mauna",
  ]
end
