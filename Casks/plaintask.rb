cask "plaintask" do
  version "0.10.0"
  sha256 "a09b81eabce9c3e1959cdac0601d6bb93dbc91fcf8e0c6161acc5f395cbbc714"

  url "https://github.com/airshiplabs/plaintask/releases/download/desktop-v#{version}/Plaintask_#{version}_aarch64.dmg"
  name "Plaintask"
  desc "Task manager that stores tasks in Markdown files"
  homepage "https://plaintask.app/"

  livecheck do
    url "https://github.com/airshiplabs/plaintask/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Plaintask.app"

  zap trash: [
    "~/Library/Application Scripts/com.airshiplabs.plaintask",
    "~/Library/Caches/com.airshiplabs.plaintask",
    "~/Library/Containers/com.airshiplabs.plaintask/Data/Library/Caches/com.airshiplabs.plaintask",
    "~/Library/Containers/com.airshiplabs.plaintask/Data/Library/HTTPStorages/com.airshiplabs.plaintask",
    "~/Library/Containers/com.airshiplabs.plaintask/Data/Library/Preferences/com.airshiplabs.plaintask.plist",
    "~/Library/Containers/com.airshiplabs.plaintask/Data/Library/WebKit/com.airshiplabs.plaintask",
    "~/Library/HTTPStorages/com.airshiplabs.plaintask",
    "~/Library/Preferences/com.airshiplabs.plaintask.plist",
    "~/Library/WebKit/com.airshiplabs.plaintask",
  ]
end
