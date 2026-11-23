cask "fastflow" do
  version "0.2.0"
  sha256 "e768970cfb0fb5677902662cef17714ebfba98c908f09d63a77cb80199d1e7db"

  url "https://github.com/excsn/fastflow/releases/download/v#{version}/fastflow-#{version}.dmg"
  name "fastflow"
  desc "Screen recorder that speeds through idle stretches"
  homepage "https://github.com/excsn/fastflow"

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"
  depends_on formula: "ffmpeg"
  depends_on formula: "webp"

  app "fastflow.app"
  binary "#{appdir}/fastflow.app/Contents/MacOS/fastflow"

  uninstall quit: "com.excsn.mac.fastflow"

  zap trash: [
    "~/Library/Application Support/com.excsn.mac.fastflow",
    "~/Library/Logs/fastflow",
  ]

  caveats <<~EOS
    fastflow lives in the menu bar. On first launch it asks for Screen Recording
    and Input Monitoring. Recordings are kept in ~/Movies/fastflow.
  EOS
end
