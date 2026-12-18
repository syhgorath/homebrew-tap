cask "gitarc" do
  arch arm: "aarch64"

  version "0.10.7"
  sha256 "e19f9a78bdefcbe490079dc2220319729847af824d88e1776203f2917aad1a9b"

  url "https://github.com/syhgorath/gitarc/releases/download/v#{version}/GitArc_#{version}_#{arch}.dmg"
  name "GitArc"
  desc "Parabolic Git & PR Lifecycle Cockpit"
  homepage "https://github.com/syhgorath/gitarc"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "GitArc.app"

  caveats <<~EOS
    GitArc is not Apple-notarized yet. If macOS Gatekeeper blocks the first launch, install with:
      brew install --cask --no-quarantine syhgorath/tap/gitarc
    or clear the quarantine attribute once:
      xattr -cr /Applications/GitArc.app
  EOS

  zap trash: [
    "~/.gitarc",
    "~/Library/Application Support/io.github.syhgorath.gitarc",
    "~/Library/Caches/io.github.syhgorath.gitarc",
  ]
end
