cask "deskflow-dev" do
  arch arm: "arm64", intel: "x86_64"

  version "1.27.0.30"
  sha256 arm:   "19d89b2cbf9a241c9fbdba70053af39d845f66bfc716002d55f4c3b5811f7c89", intel: "1f671b97b6088dabd1f5857c1375babcbd5f709382ba6c4a811e78e5182b76d4"

  url "https://github.com/deskflow/deskflow/releases/download/continuous/deskflow-continuous-macos-#{arch}.dmg"
  name "Deskflow"
  desc "Mouse and keyboard sharing utility"
  homepage "https://github.com/deskflow/deskflow"

  conflicts_with cask: "deskflow"

  depends_on macos: :monterey

  app "Deskflow.app"

  zap trash: [
     "~/Library/Saved Application State/Deskflow.savedState",
    "~/Library/Application Support/Deskflow",
  ]
end
