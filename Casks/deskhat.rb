# Homebrew cask for deskhat, published in the gadfly666/homebrew-tap repo as
# Casks/deskhat.rb. It installs the prebuilt macOS binary from the GitHub
# release, so nothing is compiled and Xcode is never needed.
# scripts/release.sh fills in version and the two sha256 values.
cask "deskhat" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0"
  sha256 arm:   "655964dd9b6c106e7770f8839c26415c0a23ea1150a298c45789b0a575e6da0e",
         intel: "7cbd5098736e8e6282824adbc2bf3a92390f0683ae17d64b05cb49b5c31a1c38"

  url "https://github.com/gadfly666/deskhat/releases/download/v#{version}/deskhat_#{version}_darwin_#{arch}"
  name "deskhat"
  desc "Give each workspace folder its own git hosting account"
  homepage "https://github.com/gadfly666/deskhat"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "deskhat_#{version}_darwin_#{arch}", target: "deskhat"

  # The binary isn't notarized: drop the quarantine flag macOS sets on
  # downloads, or Gatekeeper blocks its first run.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-d", "com.apple.quarantine", "{{staged_path}}/deskhat_#{version}_darwin_#{arch}"],
        must_succeed:   false,
        print_stderr:   false,
        writable_paths: ["deskhat_#{version}_darwin_#{arch}"],
        writable_base:  :staged_path
  end

  caveats <<~EOS
    To make gh and glab use each workspace's account, run once:
      deskhat shim install
  EOS
end
