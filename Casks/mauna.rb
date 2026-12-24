cask "mauna" do
  version "0.15.1"
  sha256 "c11b097223aacbbf61af980541bab51415c3984883f0f0434d1cbc5461e36e3a"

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
  depends_on :macos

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
