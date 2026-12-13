cask "kopuz-legacy" do
  version "1.2.1"
  sha256 "2e64e232f4e016ce73a1e5a4ecf4a6da96f177991b9845839498287026df7597"

  url "https://github.com/Kopuz-org/kopuz/releases/download/v#{version}/Kopuz-Legacy-#{version}-aarch64.dmg"
  name "Kopuz Legacy"
  desc "Legacy interface of the Kopuz music player, with the daemon built in"
  homepage "https://github.com/Kopuz-org/kopuz"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "KopuzLegacy.app"

  caveats do
    <<~EOS
      Kopuz Legacy is signed ad-hoc rather than notarized, so Gatekeeper blocks the
      first launch. Either install with

        brew install --cask --no-quarantine kopuz-org/tap/kopuz-legacy

      or clear the flag once after installing:

        xattr -d com.apple.quarantine "#{appdir}/KopuzLegacy.app"
    EOS
  end
end
