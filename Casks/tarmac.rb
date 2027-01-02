# The last Homebrew cask for Tarmac. It gets no new versions: an installed Tarmac
# updates itself, and a new install comes from the .dmg
# (https://github.com/pingeplin/tarmac#install).
cask "tarmac" do
  arch arm: "arm64"

  version "0.29.1"
  sha256 "32d6d2b2cad5f400b0ef84488a0de861ffa61ce489a5600e24b1409dc732be25"

  url "https://github.com/pingeplin/tarmac/releases/download/v#{version}/Tarmac-#{version}.dmg"
  name "Tarmac"
  desc "Whiteboard cockpit for terminals and docs"
  homepage "https://github.com/pingeplin/tarmac"

  deprecate! date:    "2027-01-02",
             because: "gets no new versions here: Tarmac updates itself, and is installed " \
                      "from https://github.com/pingeplin/tarmac/releases/latest"

  auto_updates true
  depends_on arch: :arm64
  # Tahoe (26), not Sonoma: doc/HTML cards freeze their layout with CSS `zoom`,
  # which older field WebKit no-ops entirely — cards would render at 1/K size.
  # Standardized `zoom` ships ~Safari 26.4; 17.4 is a verified no-op and the
  # range between them was never tested. See qa/one-x-display-crispness.md.
  depends_on macos: :tahoe

  app "Tarmac.app"
  # Inside the bundle, so the CLI on PATH changes with the app when the app
  # updates itself.
  binary "#{appdir}/Tarmac.app/Contents/MacOS/tarmac"

  zap trash: "~/Library/Application Support/tarmac"
end
