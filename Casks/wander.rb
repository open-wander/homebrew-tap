cask "wander" do
  version "0.2.3"

  on_macos do
    on_arm do
      sha256 "c8c3026b7953bb408ca7aaf5f93e3ffa23718495f08f1866da4dcd9313654fe6"
      url "https://github.com/open-wander/wander/releases/download/wander-v#{version}/wander_#{version}_darwin_arm64.zip"
    end
    on_intel do
      sha256 "3aea0fb2c88dc3ed7ed316547182f97c51d9a4895d2731baec4acfcaa467d2b3"
      url "https://github.com/open-wander/wander/releases/download/wander-v#{version}/wander_#{version}_darwin_amd64.zip"
    end
  end
  on_linux do
    on_arm do
      sha256 "aed640f8a69eeaafb51a4568ee66657c80c72dab97f1bda729640a89b0d114ae"
      url "https://github.com/open-wander/wander/releases/download/wander-v#{version}/wander_#{version}_linux_arm64.zip"
    end
    on_intel do
      sha256 "1e212d1675d6fd828fa3cdbf8cfc0ba37df37f3384039f136a0aba55cf22ed61"
      url "https://github.com/open-wander/wander/releases/download/wander-v#{version}/wander_#{version}_linux_amd64.zip"
    end
  end

  name "wander"
  desc "Workload orchestrator: agent, CLI and web UI"
  homepage "https://openwander.org/wander/"

  livecheck do
    url "https://github.com/open-wander/wander"
    regex(/^wander-v(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  binary "wander"

  zap :not_required
end
