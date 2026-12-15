cask "wander" do
  version "0.2.2"

  on_macos do
    on_arm do
      sha256 "3657dbdb6bbe78a76d2524fc81a9c80808b868e950a8163c0eca630646e1039a"
      url "https://github.com/open-wander/wander/releases/download/wander-v#{version}/wander_#{version}_darwin_arm64.zip"
    end
    on_intel do
      sha256 "8874c2fc35e654b98ebb8187b432cb9fc2a8d767304d32186e86ff39896b96a1"
      url "https://github.com/open-wander/wander/releases/download/wander-v#{version}/wander_#{version}_darwin_amd64.zip"
    end
  end
  on_linux do
    on_arm do
      sha256 "f532d3d67c7427d28706fca4b9d242f471b09a09ad6c222c03991d42dc2c335a"
      url "https://github.com/open-wander/wander/releases/download/wander-v#{version}/wander_#{version}_linux_arm64.zip"
    end
    on_intel do
      sha256 "8271976ba00c88a32c8632d4d79c35d83e5d864493df10cd06ed6df96d3cf93d"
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
